From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Sat, 10 Oct 2026 23:58:29 +0000
Message-ID: <571979.rc4239649412@nixpkgs.nixlore.dev>
In-Reply-To: <571979.rc4239366118@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.rc4239366118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4239649412
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
> @@ -56,16 +57,36 @@ check_hidpi_image_set() {
> [...]
> +    local dpi_x_num=$(@cut@ -d/ -f1 <<< $dpi_x)
> +    local dpi_x_dem=$(@cut@ -d/ -f2 <<< $dpi_x)
> +
> +    local dpi_y=$4
> +    local dpi_y_num=$(@cut@ -d/ -f1 <<< $dpi_y)
> +    local dpi_y_dem=$(@cut@ -d/ -f2 <<< $dpi_y)
> +
> +    @exiftool@ -q -overwrite_original \

While I’m skeptical that applications we’re likely to package are using BigTIFF images for their assets, I’ll add a test for BigTIFF. Resolution won’t be handled as accurately, but see my prior statement.
