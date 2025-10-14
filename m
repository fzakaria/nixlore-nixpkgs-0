From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk3: fix clang builds
Date: Tue, 14 Oct 2025 23:37:52 +0000
Message-ID: <449689.rc2430750571@nixpkgs.nixlore.dev>
In-Reply-To: <449689.patch.4cd527d969ee@nixpkgs.nixlore.dev>
References: <449689@nixpkgs.nixlore.dev> <449689.patch.4cd527d969ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449689#discussion_r2430750571
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
> @@ -88,6 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
>    patches = [
>      ./patches/3.0-immodules.cache.patch
>      ./patches/3.0-Xft-setting-fallback-compute-DPI-properly.patch
> +    # Backport of MR 5531 to fix sincos detection with clang
> +    # Adds proper headers and -D_GNU_SOURCE to function checks
> +    # MR 5531 was only merged into GTK 4, never backported to gtk-3-24
> +    # See: https://github.com/NixOS/nixpkgs/pull/449689
> +    # Upstream: https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/5531

Doing an upstream backport in https://gitlab.gnome.org/GNOME/gtk/-/merge_requests/9037
