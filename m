From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresql_13: drop as it's EOL
Date: Tue, 18 Nov 2025 11:35:08 +0000
Message-ID: <462543.rc2537729908@nixpkgs.nixlore.dev>
In-Reply-To: <462543.patch.a3f56d583f37@nixpkgs.nixlore.dev>
References: <462543@nixpkgs.nixlore.dev> <462543.patch.a3f56d583f37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462543#discussion_r2537729908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.md b/nixos/modules/services/databases/postgresql.md
> @@ -229,22 +229,7 @@ The upgrade process is:
> [...]
> -     ::: {.warning}
> -     The next step removes the old state-directory!
> -     :::
> -
> -     ```
> -     $ ./delete_old_cluster.sh
> -     ```
> +  5. After the upgrade it's advisable to analyze the new cluster with the `vacuumdb` command printed by the upgrades script.

@ma27 could you please look at the change I made here? I'm sure we should drop the `analyze_new_cluster` part, but I'm unsure about the `delete_old_cluster` thing.

This was added together in https://github.com/NixOS/nixpkgs/pull/149013, so it seems like it belongs together. But somehow.. it doesn't make sense semantically. Is the delete step still required? Should this actually be a separate bullet point? Or was that only relevant for < 14?
