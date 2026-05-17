From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimp: 3.0.8 -> 3.2.4
Date: Sun, 17 May 2026 18:33:09 +0000
Message-ID: <505244.rc3255278809@nixpkgs.nixlore.dev>
In-Reply-To: <505244.rc3255276880@nixpkgs.nixlore.dev>
References: <505244@nixpkgs.nixlore.dev> <505244.rc3255276880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505244#discussion_r3255278809
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
> @@ -354,8 +318,8 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru = {
>      # The declarations for `gimp-with-plugins` wrapper,
>      # used for determining plug-in installation paths
> -    majorVersion = "${lib.versions.major finalAttrs.version}.0";
> -    targetLibDir = "lib/gimp/${finalAttrs.passthru.majorVersion}";
> +    majorVersion = "${lib.versions.major finalAttrs.version}.2";
> +    targetLibDir = "lib/gimp/${lib.versions.major finalAttrs.version}.0";

The libs (and plugins) follow the API version, which is still set to 3.0: https://gitlab.gnome.org/GNOME/gimp/-/blob/master/meson.build?ref_type=heads#L58.
