From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 08:42:49 +0000
Message-ID: <470684.rc2618489460@nixpkgs.nixlore.dev>
In-Reply-To: <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.patch.a868c5fdc775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618489460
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

Okay, then what's the purpose of all the hassle above?
