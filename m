From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 16:33:47 +0000
Message-ID: <530947.rc3404808926@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401350657@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401350657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3404808926
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,179 @@
> [...]
> +      "go.mod"
> +      "go.sum"
> +      ".gitattributes"
> +      ".gitignore"
> +      ".gitmodules"
> +      ".hgignore"
> +      ".svnignore"
> +      "LICENSE"

IIUC, these patterns apply at any depth (unless they start with `/`).

So if a pkgs/by-name has its own `package-lock.json` or `go.mod`, this will ensure we don't format it.

We probably don't need `.hgignore` or `.svnignore` in a git repo, though.
