From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-cli: Allow usage of restricted methods
Date: Thu, 09 Apr 2026 15:37:40 +0000
Message-ID: <508334.c4215496830@nixpkgs.nixlore.dev>
In-Reply-To: <508334@nixpkgs.nixlore.dev>
References: <508334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508334#issuecomment-4215496830
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's likely going to take more time.

When trying to follow [the Nixpkgs Reference Manual section for Gradle](https://nixos.org/manual/nixpkgs/unstable/#gradle) with the following nix expression:
```
{
  stdenvNoCC,
  lib,
  fetchFromGitHub,
  makeWrapper,
  openjdk25_headless,
  libmatthew_java,
  dbus,
  dbus_java,
  versionCheckHook,
  gradle,
}:

stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "signal-cli";
  version = "0.14.2";

  # Building from source would be preferred, but is much more involved.
  src = fetchFromGitHub {
    owner = "AsamK";
    repo = "signal-cli";
    rev = "v${finalAttrs.version}";
    hash = "sha256-YG7R/P6X/oznRCllLnoEAkx+hjR/cGD0TTiijbATsLo=";
  };

  buildInputs = lib.optionals stdenvNoCC.hostPlatform.isLinux [
    libmatthew_java
    dbus
    dbus_java
  ];

  nativeBuildInputs = [
    makeWrapper
    gradle
  ];

  mitmCache = gradle.fetchDeps {
    inherit (finalAttrs) pname;
    data = ./deps.json;
  };

  # this is required for using mitm-cache on Darwin
  __darwinAllowLocalNetworking = true;


  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r lib $out/
    install -Dm755 bin/signal-cli -t $out/bin
  ''
  + (
    if stdenvNoCC.hostPlatform.isLinux then
      ''
        makeWrapper ${openjdk25_headless}/bin/java $out/bin/signal-cli \
          --set JAVA_HOME "${openjdk25_headless}" \
          --add-flags "-classpath '$out/lib/*:${libmatthew_java}/lib/jni'" \
          --add-flags "-Djava.library.path=${libmatthew_java}/lib/jni:${dbus_java}/share/java/dbus:$out/lib" \
          --add-flags "--enable-native-access=ALL-UNNAMED" \
          --add-flags "org.asamk.signal.Main"
      ''
    else
      ''
        wrapProgram $out/bin/signal-cli \
          --prefix PATH : ${lib.makeBinPath [ openjdk25_headless ]} \
          --set JAVA_HOME ${openjdk25_headless}
      ''
  )
  + ''
    runHook postInstall
  '';

  # Execution in the macOS (10.13) sandbox fails with
  # dyld: Library not loaded: /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa
  #   Referenced from: /nix/store/5ghc2l65p8jcjh0bsmhahd5m9k5p8kx0-zulu1.8.0_121-8.20.0.5/bin/java
  #   Reason: no suitable image found.  Did find:
  #         /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa: file system sandbox blocked stat()
  #         /System/Library/Frameworks/Cocoa.framework/Versions/A/Cocoa: file system sandbox blocked stat()
  # /nix/store/in41dz8byyyz4c0w132l7mqi43liv4yr-stdenv-darwin/setup: line 1310:  2231 Abort trap: 6           signal-cli --version
  doInstallCheck = stdenvNoCC.hostPlatform.isLinux;

  nativeInstallCheckInputs = [ versionCheckHook ];

  meta = {
    homepage = "https://github.com/AsamK/signal-cli";
    description = "Command-line and dbus interface for communicating with the Signal messaging service";
    mainProgram = "signal-cli";
    changelog = "https://github.com/AsamK/signal-cli/blob/v${finalAttrs.version}/CHANGELOG.md";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.gpl3;
    maintainers = [ lib.maintainers.klea ];
    platforms = lib.platforms.all;
  };
})
```

And running `$(nix-build -A signal-cli.mitmCache.updateScript)`, I got errors:
```
Script compilation error:
  Line 10:     compilerOptions.jvmTarget.set(JvmTarget.JVM_24)
                                                       ^ Unresolved reference: JVM_24
```
