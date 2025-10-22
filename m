From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 04:17:00 +0000
Message-ID: <450864.rc2450383183@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2450383183
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/teams.nix b/lib/tests/teams.nix
> @@ -31,6 +31,10 @@ let
>            type = types.str;
>            default = "";
>          };
> +        githubMaintainers = lib.mkOption {
> +          type = types.listOf (types.submodule (import ./maintainer-module.nix { inherit lib; }));

I assume this is unrelated to this PR, but why does `maintainer-module.nix` need to have `{ inherit lib; }` applied? All modules can access `lib` via module args.
