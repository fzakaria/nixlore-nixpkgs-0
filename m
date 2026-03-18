From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] ci: typecheck github-script code
Date: Wed, 18 Mar 2026 19:45:41 +0000
Message-ID: <485846.rc2955825905@nixpkgs.nixlore.dev>
In-Reply-To: <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
References: <485846@nixpkgs.nixlore.dev> <485846.patch.5b95c48771e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485846#discussion_r2955825905
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/github-script/default.nix b/ci/github-script/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  };
> +
> +  # Files from ci/ that are referenced by the scripts
> +  parentFiles = {
> +    "supportedBranches.js" = ../supportedBranches.js;
> +  };
> +in
> +runCommand "typecheck-ci-scripts"

Architecture nit: it feels odd that a drv specific to type-checking would be the main `default.nix`

Maybe this file should return an attrset, and `typecheck-ci-scripts` should be an attribute in that set?
