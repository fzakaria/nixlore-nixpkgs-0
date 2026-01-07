From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Wed, 07 Jan 2026 19:10:13 +0000
Message-ID: <474644.rc2669757881@nixpkgs.nixlore.dev>
In-Reply-To: <474644.patch.4b9156c64ee5@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev> <474644.patch.4b9156c64ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#discussion_r2669757881
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -67,63 +62,47 @@ stdenv.mkDerivation (
> [...]
> -      rm -rf node_modules/matrix-seshat node_modules/keytar-forked
> -      ${lib.optionalString useKeytar "ln -s ${keytar} node_modules/keytar-forked"}
> -      ln -s $seshat node_modules/matrix-seshat
> +      # linking here leads to Error: tmp-app/node_modules/matrix-seshat: file ... links out of the package
> +      cp -r $seshat tmp-app/node_modules/matrix-seshat
>  
> -      runHook postBuild
> +      ${lib.getExe asar} pack tmp-app dist/*-unpacked/resources/app.asar

```suggestion
      asar pack tmp-app dist/*-unpacked/resources/app.asar
```
please put asar into nativeBuildInputs
