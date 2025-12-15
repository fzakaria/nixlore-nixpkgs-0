From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_wmbus: init at 1.1.0
Date: Mon, 15 Dec 2025 09:40:39 +0000
Message-ID: <470684.rc2618681279@nixpkgs.nixlore.dev>
In-Reply-To: <470684.rc2618489460@nixpkgs.nixlore.dev>
References: <470684@nixpkgs.nixlore.dev> <470684.rc2618489460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470684#discussion_r2618681279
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

The Makefile should not read its data from git, as `src` does not contain a `.git`. We however need to store the commit hash used (which in this case happens to be the full version of the tag name). The original `Makefile` contains https://github.com/xaelsouth/rtl-wmbus/blob/d2be82c/Makefile#L16 - note that the `COMMIT_HASH` is already subsituted above.
