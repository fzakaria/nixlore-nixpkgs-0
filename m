From: "prauscher" <prauscher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 3.0.0
Date: Mon, 31 Aug 2026 20:11:17 +0000
Message-ID: <470414.rc3897979262@nixpkgs.nixlore.dev>
In-Reply-To: <470414.rc3897392605@nixpkgs.nixlore.dev>
References: <470414@nixpkgs.nixlore.dev> <470414.rc3897392605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470414#discussion_r3897979262
X-GitHub-Login: prauscher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wm/wmbusmeters/package.nix b/pkgs/by-name/wm/wmbusmeters/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +    tag = "${finalAttrs.version}";
> +    hash = "sha256-kguAEWFRzdjsqgiXC7wrAkkR8qvE2ksOOhT7VrDzqc4=";
> +
> +    # need to fetch revision from git
> +    leaveDotGit = true;
> +    postFetch = ''
> +      # avoid having the whole .git-folder
> +      substituteInPlace $out/Makefile --replace-fail "COMMIT_HASH?=\$(shell \$(SUPRE) git log --pretty=format:'%H' -n 1 \$(SUPOST))" "COMMIT_HASH:=$(git -C $out log --pretty=format:'%H' -n 1)"

Ah, you mean to build the patch (or just the commit hash?) during postFetch, remove .git and apply the patch later? That would be possible, I'm just not sure if this is worth the hassle: In theory we could get patch conflicts, but we only patch `Makefile` twice with quite different replacements which should never overlap. So from my point, I do not see the benefit of storing the commit hash for later use, when we only need to patch it once in `Makefile`
