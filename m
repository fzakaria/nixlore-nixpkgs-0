From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Wed, 17 Dec 2025 22:27:34 +0000
Message-ID: <470684.rc2628856554@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2618489460@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2618489460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2628856554
X-GitHub-Login: prauscher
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

It probably would be possible, but I'd rather use the tag as at least it indicates that the given commit should be used as a release. I think using a revision directly would lose this fact and maybe make updating harder
