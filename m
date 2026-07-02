From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] installIconsHook: init
Date: Thu, 02 Jul 2026 20:47:31 +0000
Message-ID: <527753.rc3516023040@nixpkgs.nixlore.dev>
In-Reply-To: <527753.rc3508529618@nixpkgs.nixlore.dev>
References: <527753@nixpkgs.nixlore.dev> <527753.rc3508529618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527753#discussion_r3516023040
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/installIconsHook/icon-install-hook.sh b/pkgs/by-name/in/installIconsHook/icon-install-hook.sh
> @@ -0,0 +1,194 @@
> [...]
> +  echo "installIconsHook: Running..."
> +
> +  local -ra RASTER_SIZES=(
> +    "8x8"
> +    "16x16"
> +    "32x32"
> +    "46x46"
> +    "64x64"

The benefit is that there is no surprises about which sizes we support. if we only support a subset, packagers will have to look through the hook and might wonder why some are missing. Or, if they don't look, might be silently supplying less icons than upstream gives because they imagine that the hook does do it for them/is complete.
