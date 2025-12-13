From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlequalizer: 1.0.0 -> 1.1.0
Date: Sat, 13 Dec 2025 22:04:47 +0000
Message-ID: <461805.rc2616555763@nixpkgs.nixlore.dev>
In-Reply-To: <461805.patch.9f39cf09606e@nixpkgs.nixlore.dev>
References: <461805@nixpkgs.nixlore.dev> <461805.patch.9f39cf09606e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461805#discussion_r2616555763
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zl/zlequalizer/package.nix b/pkgs/by-name/zl/zlequalizer/package.nix
> @@ -29,14 +30,16 @@
> [...]
>      owner = "ZL-Audio";
>      repo = "ZLEqualizer";
>      tag = "${finalAttrs.version}";
> -    hash = "sha256-9TmvjBXTrvR0+qnGDFhCczanxiry3d43QVn/pJLUREY=";
> +    hash = "sha256-c5Xg1rfe3Sgul+6dlg+G8QDAFk5t/Wq8tq7uweGsXEk=";
>      fetchSubmodules = true;
> +    # We need the .git to get the commit hash in the settings screen
> +    leaveDotGit = true;

Can we extract the information in postFetch and write it to a file? .git is easily not reproducible and that way we could extract the information and still keep it reprocible.
