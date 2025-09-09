From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Tue, 09 Sep 2025 17:02:48 +0000
Message-ID: <441147.rc2334246238@nixpkgs.nixlore.dev>
In-Reply-To: <441147.patch.00f22eb94840@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev> <441147.patch.00f22eb94840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147#discussion_r2334246238
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
> @@ -7,20 +7,34 @@
> [...]
> -    hash = "sha256-79YZaK8WrHOxSUJWxi4lc+foh4xz3EgRnjw+OrL8yqU=";
> +    hash = "sha256-WJeju+czbCw03ALW7yzGAFENCEAvDdKqHvedchd7NVY=";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "no-cp-etc-usr.patch";
> +      url = "https://github.com/user-attachments/files/22226157/no-cp-etc-usr.patch";

While this does work at the moment, I am not quite sure if references to github attachments are guaranteed to be valid in the future. For example github might decide to garbage collect them at some point in the future?
probably better to add the patch to nixpkgs (usually in the same directory as the default.nix file) and reference that file here. Something like `patches = [ ./no-cp-etc-usr.patch ]` should work.
