From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Sun, 17 Aug 2025 23:43:02 +0000
Message-ID: <433057.rc2281065540@nixpkgs.nixlore.dev>
In-Reply-To: <433057.patch.ab4281e9679a@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev> <433057.patch.ab4281e9679a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#discussion_r2281065540
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/minfeatures.nix b/lib/minfeatures.nix
> @@ -0,0 +1,16 @@
> [...]
> +      condition = builtins ? nixVersion && builtins.compareVersions "2.18" builtins.nixVersion != 1;
> +    }
> +  ];
> +in
> +# Exposes the missing features for evaluating Nixpkgs
> +builtins.map ({ description, ... }: description) (
> +  builtins.filter ({ condition, ... }: !condition) features
> +)

I wonder if it makes more sense to expose all features? That might make debugging/developing easier.

To avoid needing to filter by condition externally, we could return an attrset of `{ all, present, missing }`. Essentially `partition`ing the features list.
