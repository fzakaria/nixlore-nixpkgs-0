From: "yvnth" <yvnth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] somewm, nixos/somewm: init
Date: Wed, 14 Oct 2026 10:02:10 +0000
Message-ID: <573086.rc4269376470@nixpkgs.nixlore.dev>
In-Reply-To: <573086.rc4266678596@nixpkgs.nixlore.dev>
References: <573086@nixpkgs.nixlore.dev> <573086.rc4266678596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573086#discussion_r4269376470
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/somewm/package.nix b/pkgs/by-name/so/somewm/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +    luajit
> +    luaEnv
> +    pam
> +    pango
> +    wayland
> +    wayland-protocols
> +    wlroots_0_20
> +    xwayland

I tried this. The meson option exists, but 2.0.1 fails to compile with `-Dxwayland=disabled` (`x11_compat.h` clashes with the xcb headers, and `window.c` uses `c->surface.xwayland` unconditionally), so `xwayland` stays always on for now.
