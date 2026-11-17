From: "Robert Medeiros" <robert@crimeminister.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] jolt: init at 0.8.29
Date: Tue, 17 Nov 2026 02:22:51 +0000
Message-ID: <589285.patch.fc868edc8897@nixpkgs.nixlore.dev>
In-Reply-To: <589285@nixpkgs.nixlore.dev>
References: <589285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589285/commits/fc868edc8897ec6f3e8acbfb5e7c0b618624b21d
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jolt/package.nix | 97 ++++++++++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/jo/jolt/package.nix

diff --git a/pkgs/by-name/jo/jolt/package.nix b/pkgs/by-name/jo/jolt/package.nix
new file mode 100644
index 000000000000..f117cf24159a
--- /dev/null
+++ b/pkgs/by-name/jo/jolt/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  chez,
+  makeWrapper,
+  pkg-config,
+  xxd,
+  lz4,
+  zlib,
+  ncurses,
+  openssl,
+  cacert,
+  git,
+  unzip,
+  libuuid,
+  libiconv,
+  versionCheckHook,
+}:
+
+let
+  runtimePath = lib.makeBinPath [
+    git
+    unzip
+  ];
+  opensslLibraryPath = lib.makeLibraryPath [ openssl ];
+  cacertFile = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jolt";
+  version = "0.8.29";
+
+  src = fetchFromGitHub {
+    owner = "jolt-lang";
+    repo = "jolt";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CFuq6dpGCgkQyHxVyNRAzrq1sxhMZfvomm0pX18R3C0=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    chez
+    makeWrapper
+    pkg-config
+    xxd
+  ];
+
+  buildInputs = [
+    lz4
+    zlib
+    ncurses
+    openssl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libuuid ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  env = {
+    JOLT_VERSION = finalAttrs.version;
+  };
+
+  dontConfigure = true;
+
+  buildPhase = ''
+    runHook preBuild
+    scheme --script host/chez/build-jolt.ss release target/release/jolt
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 target/release/jolt $out/bin/jolt
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/jolt" \
+      --prefix PATH : "${runtimePath}" \
+      --set-default JOLT_OPENSSL_LIBDIR "${opensslLibraryPath}" \
+      --set-default SSL_CERT_FILE "${cacertFile}"
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  meta = {
+    description = "Clojure implementation on Chez Scheme";
+    homepage = "https://github.com/jolt-lang/jolt";
+    changelog = "https://github.com/jolt-lang/jolt/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ crimeminister ];
+    platforms = lib.platforms.unix;
+    mainProgram = "jolt";
+  };
+})
