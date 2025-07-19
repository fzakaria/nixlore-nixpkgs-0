From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_18: turn off NUMA support in 18beta2 as well
Date: Sat, 19 Jul 2025 09:39:07 +0000
Message-ID: <426617.rc2217258278@nixpkgs.nixlore.dev>
In-Reply-To: <426617.patch.cf0661c6f3ce@nixpkgs.nixlore.dev>
References: <426617@nixpkgs.nixlore.dev> <426617.patch.cf0661c6f3ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426617#discussion_r2217258278
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -106,7 +106,8 @@ let
>          # ERROR:  invalid NUMA node id outside of allowed range [0, 0]: 1
>          # https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3031680123
>          # https://www.postgresql.org/message-id/flat/E1u1tr8-003BbN-2E%40gemulon.postgresql.org
> -        && version != "18beta1",
> +        && version != "18beta1"
> +        && version != "18beta2",

I think we can drop `beta1` here. I wouldn't want to maintain these going forward, so we should only reference those that are in-tree. Out-of-tree users can always override `numaSupport = false`.
