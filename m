From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Tue, 13 Oct 2026 03:33:51 +0000
Message-ID: <571979.rc4254431157@nixpkgs.nixlore.dev>
In-Reply-To: <571979.rc4254075768@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.rc4254075768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4254431157
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
> @@ -80,8 +80,14 @@ set_resolution() {
>      local dpi_x=$3
>      local dpi_y=$4
>  
> -    @exiftool@ -q -overwrite_original \
> -        -IFD$offset:XResolution=$dpi_x_num/$dpi_x_dem -IFD$offset:YResolution=$dpi_y_num/$dpi_y_dem -- "$out"
> +    # Using exiftool allows for rationals to be set exactly, but it doesn’t support BigTIFF.
> +    if @file@ "$out" | grep -q "Big TIFF"; then

Yeah. I’ll fix both of those then merge when the checks pass.
