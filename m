From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sun, 07 Sep 2025 16:48:38 +0000
Message-ID: <440273.rc2328761413@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2326749011@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2326749011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2328761413
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb/default.nix b/pkgs/development/compilers/llvm/common/lldb/default.nix
> @@ -149,7 +142,7 @@ stdenv.mkDerivation (
>      ++ lib.optionals (lib.versionAtLeast release_version "18" && enableManpages) [
>        python3.pkgs.myst-parser
>      ]
> -    ++ lib.optionals (lib.versionAtLeast release_version "14") [
> +    ++ [
>        ninja
>      ];

Right. Do you want me to commit to that here? I feel like the ordering of some list concatenations is not too distasteful, and while I don’t love the empty lists and strings they’re a lot better than `${if … then … else null} = …;` contortions.

My feeling is that there are already a lot of things like this in the LLVM packaging, many with explicit comments about needing clean‐up, so it’s overdue for someone going over these in general. I can certainly add comments to these if you’d like. If you want me to clean up the specific things I’m introducing here on `staging` then I can try to do that, but I definitely don’t want to add cleaning up all the pre‐existing instances to my backlog; frankly this whole project ended up taking longer than expected and I’m running out of steam a little, so I would prefer to get this landed and then switch gears to other work I’ve been neglecting as soon as possible.
