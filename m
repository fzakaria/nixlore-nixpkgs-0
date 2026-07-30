From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Thu, 30 Jul 2026 12:30:18 +0000
Message-ID: <491344.rc3682647166@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3670020829@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3670020829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3682647166
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +    url = "https://nexus-mods.github.io/duckdb-level-pivot/current_release/v1.5.1/linux_amd64/level_pivot.duckdb_extension.gz";
> +    hash = "sha256-+CKjeCbhl1VXrv+7MPwaea1KEEi0VaQpugtr8DEBMGU=";
> +  };
> +
> +  # pnpm's deploy command needs the original archives for Git-hosted
> +  # dependencies. fetchPnpmDeps installs their contents but does not retain
> +  # those archives in the form deploy expects.
> +  gitDependencyTarballs = [

I suppose that's a question for upstream. IIUC, they _are_ pinning tags or revisions from git/github,[^1] but pnpm doesn't track that in a way that our MITM cache can intercept _(EDIT: yes, that's also what your comment states)_. So this list of git dependency pins is a workaround for nixpkgs' pnpm limitations.

In the short/medium term, an update script could scan through `src`'s `pnpm-lock.yaml` looking for `git` and `github` entries, assert they pin a specific revision, and then use [`nix-prefetch-url`](https://nix.dev/manual/nix/latest/command-ref/nix-prefetch-url) to identify the NAR hash, writing relevant data to a `./pnpm-git-lock.json` file we can use in the derivation.

Maybe long-term the nixpkgs js team will come up with some pnpm hooks that support these dependencies better?

[^1]: e.g., https://github.com/Nexus-Mods/Vortex/blob/v2.4.0/pnpm-lock.yaml#L270
