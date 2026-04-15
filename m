From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] borgmatic: 2.1.3 -> 2.5.1; upstream fixes for tests using hardcoded /tmp/ paths
Date: Wed, 15 Apr 2026 14:38:04 +0000
Message-ID: <502188.rc3087275686@nixpkgs.nixlore.dev>
In-Reply-To: <502188.rc3066202778@nixpkgs.nixlore.dev>
References: <502188@nixpkgs.nixlore.dev> <502188.rc3066202778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502188#discussion_r3087275686
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/borgmatic/package.nix b/pkgs/by-name/bo/borgmatic/package.nix
> @@ -34,10 +34,21 @@ python3Packages.buildPythonApplication rec {
>      ]
>      ++ optional-dependencies.apprise;
>  
> +  patches = [
> +    # Tests write to hardcoded /tmp/ paths; use pytest's tmp_path fixture instead
> +    # to avoid PermissionError when stale files are owned by a different build user.
> +    ./fix-hardcoded-tmp-in-tests.patch

filed: https://projects.torsion.org/borgmatic-collective/borgmatic/pulls/1296
