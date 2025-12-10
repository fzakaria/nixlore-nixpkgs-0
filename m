From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meshtasticd: build from source, nixos/meshtastic: init
Date: Wed, 10 Dec 2025 17:49:29 +0000
Message-ID: <466509.rc2607650168@nixpkgs.nixlore.dev>
In-Reply-To: <466509.rc2607427521@nixpkgs.nixlore.dev>
References: <466509@nixpkgs.nixlore.dev> <466509.rc2607427521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466509#discussion_r2607650168
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meshtastic-web/package.nix b/pkgs/by-name/me/meshtastic-web/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchurl,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "meshtastic-web";
> +  version = "2.6.7";
> +
> +  src = fetchurl {
> +    url = "https://github.com/meshtastic/web/releases/download/v${finalAttrs.version}/build.tar";

There are issues with the `protobuf` generation:

```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/l2mv38cpf3n07vsc10npaapqwgcznbxp-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Executing pnpmConfigHook
Using fetcherVersion: 2
Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
No projects matched the filters in "/build/source"
Patching scripts
patching script interpreter paths in 
No arguments supplied to patchShebangs
Finished pnpmConfigHook
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running pnpm run --filter @meshtastic/protobufs-ws gen

> @meshtastic/protobufs-ws@0.0.0 gen /build/source/packages/protobufs
> buf generate

Failure: the server hosted at that remote is unavailable.
/build/source/packages/protobufs:
 ERR_PNPM_RECURSIVE_RUN_FIRST_FAIL  @meshtastic/protobufs-ws@0.0.0 gen: `buf generate`
Exit status 1
 WARN   Local package.json exists, but node_modules missing, did you mean to install?
```

And here's the expression I tried:

```nix
{
  lib,
  stdenv,
  fetchFromGitHub,
  pnpm_9,
  nodejs,
  buf,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "meshtastic-web";
  version = "2.6.7";

  src = fetchFromGitHub {
    owner = "meshtastic";
    repo = "web";
    tag = "v${finalAttrs.version}";
    hash = "sha256-PVM6GALwsvi8fV41Y4Uqihg/eWmpM3QAUnMpQTHPPgE=";
    fetchSubmodules = true;
  };

  pnpmWorkspaces = [ "*" ];
  pnpmDeps = pnpm_9.fetchDeps {
    inherit (finalAttrs) pname version src pnpmWorkspaces;
    fetcherVersion = 2;
    hash = "sha256-p8AdAYqaHoKaWirNy9uPLs/kRDVNDcXBJQ1y29MVAA0=";
  };

  nativeBuildInputs = [
    pnpm_9.configHook
    nodejs
    buf
  ];
  buildPhase = ''
    runHook preBuild

    echo Running pnpm run --filter '@meshtastic/protobufs-ws' gen
    pnpm run --filter '@meshtastic/protobufs-ws' gen
    pnpm run --filter '*' build

    runHook postBuild
  '';

  meta = {
    description = "Meshtastic Web Client/JS Monorepo";
    homepage = "https://github.com/meshtastic/web";
    license = lib.licenses.gpl3Plus;
    platforms = lib.platforms.all;
    maintainers = with lib.maintainers; [ drupol ];
  };
})
```
