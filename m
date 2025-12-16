From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Tue, 16 Dec 2025 02:19:46 +0000
Message-ID: <470684.rc2621513625@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2618489460@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2618489460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2621513625
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_wmbus/package.nix b/pkgs/by-name/rt/rtl_wmbus/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      # avoid having the whole .git-folder
> +      substituteInPlace $out/Makefile --replace-fail "COMMIT_HASH?=\$(shell git log --pretty=format:'%H' -n 1)" "COMMIT_HASH:=$(git -C $out log --pretty=format:'%H' -n 1)"
> +
> +      rm -rf $out/.git
> +    '';
> +  };
> +
> +  # avoid reading the version from git to avoid fetching all tags

I see.

On the other hand, since the release tag really is just a shorten version of the hash of the corresponding commit, I wonder if it's possible that we just use the revision directly:
- `version = "0-unstable-2021-05-06;`
- `rev = "d2be82cfa2180efb19937ad806dce62b5fe846a0";`
- `"COMMIT_HASH=${finalAttrs.src.rev}"`
