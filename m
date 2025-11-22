From: "aljazerzen" <aljazerzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zensical: init at 0.0.15
Date: Sat, 22 Nov 2025 12:22:41 +0000
Message-ID: <460052.rc2553112817@nixpkgs.nixlore.dev>
In-Reply-To: <460052.rc2550646997@nixpkgs.nixlore.dev>
References: <460052@nixpkgs.nixlore.dev> <460052.rc2550646997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2553112817
X-GitHub-Login: aljazerzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zensical/package.nix b/pkgs/by-name/ze/zensical/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "zensical";
> +  version = "0.0.5";
> +  pyproject = true;
> +
> +  src = fetchPypi {

zensical/zensical repo has some pre-publish scripts that clone in zensical/ui and link `dist/` as `src/zensical/templates/`. This PR did initially use `"combined"` to merge the source from two repos.

I was [advised to use `fetchPypi` instead of `"combined"`](https://github.com/NixOS/nixpkgs/pull/460052#discussion_r2508256850), because `fetchPypi` can be auto updated.

In any case, I have added a comment about it.
