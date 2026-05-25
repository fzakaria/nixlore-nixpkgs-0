From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.lgi: Backport fix for GLib 2.88
Date: Mon, 25 May 2026 18:38:49 +0000
Message-ID: <523825.rc3299534745@nixpkgs.nixlore.dev>
In-Reply-To: <523825.rc3299412880@nixpkgs.nixlore.dev>
References: <523825@nixpkgs.nixlore.dev> <523825.rc3299412880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523825#discussion_r3299534745
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -303,13 +303,10 @@ in
> [...]
>  
> -      # https://github.com/lgi-devs/lgi/issues/346
> -      # https://gitlab.archlinux.org/archlinux/packaging/packages/lgi/-/issues/1
> -      (fetchpatch {
> -        name = "glib-2.86.0.patch";
> -        url = "https://gitlab.archlinux.org/archlinux/packaging/packages/lgi/-/raw/05a0c9df75883da235bacd4379b769e7d7713fb9/0001-Use-TypeClass.get-instead-of-.ref.patch";
> -        hash = "sha256-Z1rNv0VzVrK41rV73KiPXq9yLaNxbTOFiSd6eLZyrbY=";
> -      })

Yes, [the 2.88 patch includes a 2.86 specific section](https://github.com/lgi-devs/lgi/pull/361/changes#diff-429f66bc0d7bbfb43bf1b545dfcab54a07b6c0977e8abc690495c6d9e93f1e42R83-R88) which is [also present in this PR](https://github.com/NixOS/nixpkgs/pull/523825/changes#diff-6115da9bb8c6c02d2555264c280a33f6115c751944c0200c44f7f8c10e3f2ee2R21-R28).

Since [the *awesome* build failures referenced `load_enum`](https://hydra.nixos.org/build/329553441/nixlog/1) and this PR fixes the *awesome* build, I assume that's sorted.
