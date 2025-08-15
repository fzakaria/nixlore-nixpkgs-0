From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files
Date: Fri, 15 Aug 2025 10:59:44 +0000
Message-ID: <433695.rc2278796589@nixpkgs.nixlore.dev>
In-Reply-To: <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
References: <433695@nixpkgs.nixlore.dev> <433695.patch.af366f391d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433695#discussion_r2278796589
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -1,256 +1,44 @@
> [...]
> -                  ];
> -                }).config.system.build.toplevel;
> -            }
> -      );
> -
> +      inherit (imports.lib.outputs) lib;
> +      inherit (imports.pkgs.outputs) legacyPackages;
> +      checks = lib.zipAttrsWith (name: lib.foldl lib.mergeAttrs { }) [

thought: A function that merges attrs and requires no conflicts would be an improvement over this or what we had with `//`. `unsafeGetAttrPos` can help provide a good error message.
Out of scope though.
