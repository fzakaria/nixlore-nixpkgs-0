From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] element-desktop: use electron-builder, update to electron_39, update license
Date: Wed, 07 Jan 2026 19:13:00 +0000
Message-ID: <474644.rc2669765607@nixpkgs.nixlore.dev>
In-Reply-To: <474644.patch.4b9156c64ee5@nixpkgs.nixlore.dev>
References: <474644@nixpkgs.nixlore.dev> <474644.patch.4b9156c64ee5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474644#discussion_r2669765607
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
> @@ -67,63 +62,47 @@ stdenv.mkDerivation (
> [...]
> +    preBuild = ''
> +      # Apply upstream patch
> +      # Can be removed if upstream removes patches/@types+auto-launch+5.0.5.patch introduced in
> +      # https://github.com/element-hq/element-desktop/commit/5e882f8e08d58bf9663c8e3ab33885bf7b3709de
> +      node ./node_modules/patch-package/index.js
>      '';
> +    postBuild = ''
> +      ${lib.getExe asar} extract dist/*-unpacked/resources/app.asar tmp-app

```suggestion
      asar extract dist/*-unpacked/resources/app.asar tmp-app
```
