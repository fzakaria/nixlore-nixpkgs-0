From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Sun, 04 Oct 2026 18:01:51 +0000
Message-ID: <491344.rc4178715209@nixpkgs.nixlore.dev>
In-Reply-To: <491344.rc3670020829@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.rc3670020829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r4178715209
X-GitHub-Login: caniko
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

Included your [update helper and JSON pins](https://github.com/NixOS/nixpkgs/blob/4d03b97ebc62118f88d90c5f2442ea9d79a5eb94/pkgs/by-name/vo/vortex/package.nix#L363-L367). Hosted tests check pin extraction against the 2.4.0 lockfile and verify the already fetched archive hashes; they do not discover a newer release.

AI-assisted: OpenCode (Sol-6.1).
