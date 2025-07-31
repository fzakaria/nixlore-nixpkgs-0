From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wahay: init at 0.2
Date: Thu, 31 Jul 2025 10:33:02 +0000
Message-ID: <429517.rc2245001958@nixpkgs.nixlore.dev>
In-Reply-To: <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
References: <429517@nixpkgs.nixlore.dev> <429517.patch.f3245b67d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429517#discussion_r2245001958
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wahay/package.nix b/pkgs/by-name/wa/wahay/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +          lib.makeBinPath [
> +            tor
> +            mumble
> +          ]
> +        }
> +  '';
> +
> +  enableParallelBuilding = true;

Suggested changes:

- Replace Git invocations in Makefile more flexibly (feel free to keep previous version),
- create writable home directory through `writableTmpDirAsHomeHook` for tests,
- run tests through Makefile (default `checkPhase` from `buildGoModule` relies on functions defined during `buildPhase`, which we override with our own),
- install man page,
- wrap application using `wrapGAppsHook3`,
- remove redundant `enableParallelBuilding = true` (set by default by buildGoModule), and
- provide an explicit update script.

If we wanted parallel building, we could add  `''${enableParallelBuilding+-j "$NIX_BUILD_CORES"}` and `''${enableParallelChecking+-j "$NIX_BUILD_CORES"}` to the `make` invocations, however both the `build` and `test` targets only ever execute a single command and would not benefit from parallelisation.

With the writeable home directory, the tests all pass on my `x86_64-linux` machine.

```suggestion
{
  lib,
  stdenv,
  buildGoModule,
  fetchFromGitHub,
  gnumake,
  pkg-config,
  gtk3,
  rubyPackages,
  tor,
  mumble,
  installShellFiles,
  wrapGAppsHook3,
  writableTmpDirAsHomeHook,
  nix-update-script,
}:

buildGoModule (finalAttrs: {
  pname = "wahay";
  version = "0.2";

  outputs = [
    "out"
    "man"
  ];

  src = fetchFromGitHub {
    owner = "digitalautonomy";
    repo = "wahay";
    tag = "v${finalAttrs.version}";
    hash = "sha256-59gVGDElIs+OQ/ELwOFjz6YqG18iHqoa2yYF2Ddi0/o=";
  };

  vendorHash = "sha256-w8lUnvy5dPMHWbzyyTq9Q/kE/4vSuOHffaY9CeasvQ0=";

  buildInputs = [
    gtk3
  ];

  nativeBuildInputs = [
    gnumake
    pkg-config
    rubyPackages.sass
    installShellFiles
    wrapGAppsHook3
  ];

  postPatch = ''
    # Avoid Git invocation: Remove assignments starting with ‘$(shell git’
    sed -E -i \
      -e '/^\w+\s*[+:]?=\s*\$\(shell\s+git\>/d' \
      Makefile
  '';

  buildPhase = ''
    runHook preBuild

    make TAG_VERSION=v${finalAttrs.version} \
         BUILD_TIMESTAMP="$(date -u -d "@$SOURCE_DATE_EPOCH" '+%Y-%m-%d %H:%M:%S')" \
         build

    runHook postBuild
  '';

  checkPhase = ''
    runHook preCheck

    make test

    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall

    installBin bin/wahay
    installManPage packaging/ubuntu/ubuntu/usr/share/man/man1/wahay.1.gz

    runHook postInstall
  '';

  preFixup = ''
    gappsWrapperArgs+=(
      --prefix PATH : ${
        lib.escapeShellArg (
          lib.makeBinPath [
            tor
            mumble
          ]
        )
      }
    )
  '';

  passthru.updateScript = nix-update-script { };
```
