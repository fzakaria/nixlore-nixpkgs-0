From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smithy-cli: init at version 1.68.0
Date: Wed, 04 Mar 2026 00:45:42 +0000
Message-ID: <496404.rc2881216917@nixpkgs.nixlore.dev>
In-Reply-To: <496404.patch.cfe0627fabce@nixpkgs.nixlore.dev>
References: <496404@nixpkgs.nixlore.dev> <496404.patch.cfe0627fabce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496404#discussion_r2881216917
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix

We should try building this from source first. This seems to be a standard Gradle project.

https://github.com/smithy-lang/smithy/tree/main/smithy-cli

https://nixos.org/manual/nixpkgs/unstable#gradle

Not sure if we need to worry about their Gradle build trying to download Amazon Corretto though.

https://github.com/smithy-lang/smithy/blob/1.68.0/smithy-cli/build.gradle.kts#L124-L142

Might be something like this?

```nix
{
  fetchFromGitHub,
  gradle,
  jre,
  lib,
  makeWrapper,
  nix-update-script,
  stdenv,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "smithy-cli";
  version = "1.68.0";

  src = fetchFromGitHub {
    owner = "smithy-lang";
    repo = "smithy";
    tag = finalAttrs.version;
    hash = "sha256-jME/yF6i+hQFMr8lseRKS8uSv0s6HNWqBfsRuSSzonI=";
  };

  sourceRoot = "${finalAttrs.src.name}/smithy-cli";

  nativeBuildInputs = [
    gradle
    makeWrapper
  ];

  mitmCache = gradle.fetchDeps {
    inherit (finalAttrs) pname;
    data = ./deps.json;
  };

  # Required for using mitm-cache on Darwin
  __darwinAllowLocalNetworking = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/{bin,share}

    cp build/libs/smithy-cli.jar $out/share

    makeWrapper ${lib.meta.getExe jre} $out/bin/smithy \
      --add-flags "-jar $out/share/smithy-cli.jar"

    runHook postInstall
  '';

  passthru = {
    updateScript = nix-update-script { };
  };

  meta = {
    description = "Smithy command line interface";
    homepage = "https://github.com/smithy-lang/smithy";
    license = lib.licenses.asl20;
    sourceProvenance = with lib.sourceTypes; [
      binaryBytecode
      fromSource
    ];
    mainProgram = "smithy";
    maintainers = with lib.maintainers; [ joshgodsiff ];
  };
})
```
