From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 17:14:50 +0000
Message-ID: <487711.rc3493488749@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3493488749
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    mainProgram = "electronProject";
> +    description = "electron project";
> +  };
> +})

No need to complicate it by using pnpm.

```suggestion
{
  stdenv,
  buildNpmPackage,
  fetchFromGitHub,
  electron,
}:
buildNpmPackage (finalAttrs: {
  pname = "electron-project";
  version = "1.0";

  src = fetchFromGitHub {
    owner = "JaneElectron";
    repo = "ElectronProject";
    tag = finalAttrs.version;
    hash = "...";
  };

  npmDepsHash = "...";

  # Must be in buildInputs since the Electron is the
  # Electron running on the host machine
  buildInputs = [
    electron.wrapElectronHook
  ];

  env = {
    ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
  };

  postBuild = ''
    cp -r ${electron.dist} electron-dist
    chmod -R u+w electron-dist

    export npm_config_nodedir=${electron.headers}
    npm exec electron-builder -- \
      --config electron-builder.json \
      --dir \
      -c.electronDist=electron-dist
      -c.electronVersion=${electron.version}
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p "$out/share"

    cp -r dist/resources $out/share/electron-program

    runHook postInstall
  '';

  meta = {
    mainProgram = "ElectronProject";
    /* ... */
  };
})
```
