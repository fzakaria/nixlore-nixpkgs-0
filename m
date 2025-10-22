From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.teams: Sync from GitHub (members/shortName/scope)
Date: Wed, 22 Oct 2025 04:12:05 +0000
Message-ID: <450864.rc2450377342@nixpkgs.nixlore.dev>
In-Reply-To: <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev> <450864.patch.7636389851e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864#discussion_r2450377342
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/computed-team-list.nix b/maintainers/computed-team-list.nix
> @@ -0,0 +1,51 @@
> +# Extends ./team-list.nix with synced GitHub information from ./github-teams.json
> +let
> +  githubTeams = builtins.fromJSON (builtins.readFile ./github-teams.json);
> +in

Q: do you get a significant performance benefit to having this in its own `let in`? If it was moved to the other `let in`, we'd be able to use `lib.importJSON`.
