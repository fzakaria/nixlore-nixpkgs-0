From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.graphics_cmds: fix issues identified in #565702
Date: Sat, 10 Oct 2026 21:36:07 +0000
Message-ID: <571979.rc4239287819@nixpkgs.nixlore.dev>
In-Reply-To: <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
References: <571979@nixpkgs.nixlore.dev> <571979.patch.0b6e7bcc3db6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571979#discussion_r4239287819
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil b/pkgs/os-specific/darwin/by-name/gr/graphics_cmds/extra-bins/tiffutil
> @@ -56,16 +57,36 @@ check_hidpi_image_set() {
> [...]
> +
> +set_resolution() {
> +    local out=$1
> +    local offset=$2
> +
> +    local dpi_x=$3
> +    local dpi_x_num=$(@cut@ -d/ -f1 <<< $dpi_x)
> +    local dpi_x_dem=$(@cut@ -d/ -f2 <<< $dpi_x)

nit: dem -> den(ominator)?
