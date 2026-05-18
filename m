From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] siyuan: support darwin
Date: Mon, 18 May 2026 12:32:55 +0000
Message-ID: <521546.rc3258901430@nixpkgs.nixlore.dev>
In-Reply-To: <521546.patch.062581ebdc8c@nixpkgs.nixlore.dev>
References: <521546@nixpkgs.nixlore.dev> <521546.patch.062581ebdc8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521546#discussion_r3258901430
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -114,26 +117,53 @@ stdenv.mkDerivation (finalAttrs: {
>      # link kernel into the correct starting place so that electron-builder can copy it to it's final location
>      mkdir kernel-${platformId}
>      ln -s ${finalAttrs.kernel}/bin/kernel kernel-${platformId}/SiYuan-Kernel
> +  ''
> +  # electron-builder needs to write Info.plist inside Electron.app
> +  + lib.optionalString isDarwin ''
> +    cp -r ${electron.dist} electron-dist
> +    chmod -R u+w electron-dist

We should just do this unconditionally to simplify the logic of specifying -c.electronDist.
