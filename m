From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Wed, 18 Mar 2026 19:44:31 +0000
Message-ID: <485846.rc2955820433@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2955820433
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/default.nix b/ci/github-script/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      nix-build --no-out-link "$@" \
> +        ${toString ./..} -A typecheck-ci-scripts
> +    '';
> +  }
> +  ''
> +    # Set up directory structure matching the source layout
> +    mkdir -p github-script
> +    cp -r ${./.}/* github-script/

This has the same pitfalls as `src = ./.`, including transient files becoming build inputs and unrelated changes to nix files (like formatting) causing rebuilds.

Is it worth using an actual `src` attribute with `cleanSource` and/or `fileset` filtering?
