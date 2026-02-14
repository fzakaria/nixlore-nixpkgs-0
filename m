From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-{settings-daemon,shell,control-center}: fix duplicated sinks
Date: Sat, 14 Feb 2026 16:15:32 +0000
Message-ID: <487154.rc2807645850@nixpkgs.nixlore.dev>
In-Reply-To: <487154.patch.1dee87202dbe@nixpkgs.nixlore.dev>
References: <487154@nixpkgs.nixlore.dev> <487154.patch.1dee87202dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487154#discussion_r2807645850
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
> @@ -120,6 +120,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # fix https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/issues/39
> +    (fetchpatch {
> +      name = "fix-duplicated-virtual-sinks.patch";
> +      url = "https://gitlab.gnome.org/GNOME/libgnome-volume-control/-/commit/3e68238ed7c9d3f26f8bfaf03780f79ce7c7043e.patch";
> +      hash = "sha256-miOtI0Y/dUCLtTU5Wckp34k1JEJ87wyoDWAt8Cc1BOI=";
> +      stripLen = 1;
> +      extraPrefix = "subprojects/gvc/";
> +    })

This is included in #490335 so this can be removed.

I'll test if the other 2 patches are needed when #490335 reaches nixos-unstable.

Mark this PR as draft for now.
