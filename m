From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Sun, 01 Feb 2026 03:17:23 +0000
Message-ID: <433695.rc2750460080@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2750460080
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,54 @@
> [...]
> -                  ];
> -                }).config.system.build.toplevel;
> -            }
> -      );
> -
> +      inherit (directories.lib.outputs) lib;
> +      inherit (directories.pkgs.outputs) legacyPackages;
> +      checks = lib.zipAttrsWith (name: lib.foldl lib.mergeAttrs { }) [

`builtins.zipAttrsWith` here is merging the system attrs, great.

`foldl mergeAttrs {}` could be replaced by [`mergeAttrsList`](https://noogle.dev/f/lib/mergeAttrsList). Both approaches use `//` under the hood, but `mergeAttrsList` uses a binary merge instead of a linear fold.

Both the fold and mergeAttrsList seem to preserve attr position.

There's also a case to be made for using [`unionOfDisjoint`](https://noogle.dev/f/lib/attrsets/unionOfDisjoint), which causes any attrs present on both sides of the `//` to throw when evaluated.
