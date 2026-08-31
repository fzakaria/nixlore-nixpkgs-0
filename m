From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmbusmeters: init at 3.0.0
Date: Mon, 31 Aug 2026 18:50:55 +0000
Message-ID: <470414.rc3897392605@nixpkgs.nixlore.dev>
In-Reply-To: <470414.patch.abe288b72130@nixpkgs.nixlore.dev>
References: <470414@nixpkgs.nixlore.dev> <470414.patch.abe288b72130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470414#discussion_r3897392605
X-GitHub-Login: SuperSandro2000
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

Patching like this should be done in postPatch to avoid having patch conflicts. Maybe we just write it into a file and read it from there in postPatch
