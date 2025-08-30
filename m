From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Sat, 30 Aug 2025 09:14:02 +0000
Message-ID: <426687.rc2311873699@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311873699
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,192 @@
> [...]
> +
> +    mode = lib.mkOption {
> +      default = "prod";
> +      type = lib.types.enum [
> +        "prod"
> +        "dev"
> +        "demo"
> +      ];

Note: an enum will provide good documentation, and good feedback if the config has typos. It **is** a good choice here.

However, it also requires additional maintenance (by you) whenever upstream adds, removes, or renames modes.

I'm **not suggesting** you switch to a more relaxed type now, but you might consider doing so _if_ this becomes too much of a maintenance burden, over time.

An example of a more relaxed type might be `nonEmptyStr`. You could also create/override a type with a bespoke `description`.
