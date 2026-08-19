From: "cethien" <cethien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pokemmo-installer: broken / outdated
Date: Wed, 19 Aug 2026 08:50:52 +0000
Message-ID: <554057.c5339760953@nixpkgs.nixlore.dev>
In-Reply-To: <554057@nixpkgs.nixlore.dev>
References: <554057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554057#issuecomment-5339760953
X-GitHub-Login: cethien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update on the launcher:

managed to create a working gradle package:

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  gradle,
  makeWrapper,
  openjdk25,
  gtk3,
  glib,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "pokemmo-launcher";
  version = "4.0f";

  src = fetchFromGitHub {
    owner = "PokeMMO";
    repo = "pokemmo-launcher";
    tag = "v${finalAttrs.version}";
    hash = "sha256-35QgL9J72fNek8UopVbFIZpJDqR7ogjGcKYic/NiSQU=";
  };

  nativeBuildInputs = [
    gradle
    makeWrapper
    openjdk25
  ];

  buildInputs = [
    gtk3
    glib
  ];

  mitmCache = gradle.fetchDeps {
    pkg = finalAttrs.finalPackage;
    data = ./deps.json;
  };

  gradleFlags = [
    "-Porg.gradle.java.installations.auto-download=false"
  ];

  gradleBuildTask = "jarAWT";

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/pokemmo $out/bin

    cp build/libs/launcher-awt.jar $out/share/pokemmo/

    makeWrapper ${openjdk25}/bin/java $out/bin/pokemmo \
      --add-flags "-jar $out/share/pokemmo/launcher-awt.jar" \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}"
    runHook postInstall
  '';
})
```

issue is, the launcher seems to just run a gtk window and downloads some assets + the binary which he tries to launch, which causes the error with the dynamically linked binarys
