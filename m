From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: fix missing web device_page
Date: Sat, 21 Nov 2026 14:57:17 +0000
Message-ID: <588571.rc4653263943@nixpkgs.nixlore.dev>
In-Reply-To: <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
References: <588571@nixpkgs.nixlore.dev> <588571.patch.4f98870f9b03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588571#discussion_r4653263943
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
> @@ -232,8 +236,43 @@ stdenv.mkDerivation (finalAttrs: {
>    postInstall = ''
>      mv $out/LICENSE.txt $out/share/BambuStudio/LICENSE.txt
>      mv $out/README.md $out/share/BambuStudio/README.md
> +
> +    mkdir -p $out/share/BambuStudio/web/device_page/dist
> +    cp -r ${finalAttrs.passthru.device_page}/dist/* $out/share/BambuStudio/web/device_page/dist/

```suggestion
    mkdir -p $out/share/BambuStudio/web/device_page
    cp -r --no-preserve=mode ${finalAttrs.passthru.device_page}/dist $out/share/BambuStudio/web/device_page/dist
```
