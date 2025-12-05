From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: migrate to by-name
Date: Fri, 05 Dec 2025 01:52:00 +0000
Message-ID: <467970.rc2591146351@nixpkgs.nixlore.dev>
In-Reply-To: <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
References: <467970@nixpkgs.nixlore.dev> <467970.patch.c727b0f381e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467970#discussion_r2591146351
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-prefetch-scripts/package.nix b/pkgs/by-name/ni/nix-prefetch-scripts/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    ];
> +
> +    meta = {
> +      description = "Collection of all the nix-prefetch-* scripts which may be used to obtain source hashes";
> +      maintainers = with lib.maintainers; [ bennofs ];
> +      platforms = lib.platforms.unix;
> +      mainProgram = "nix-prefetch-scripts";
> +    };

This file should directly return the `buildEnv` derivation, not an attribute set containing it. The by-name structure expects each package file to evaluate to a single derivation.

Remove the outer braces wrapping the attribute set (lines 12 and 33) so the file structure matches other by-name packages that use `buildEnv`, such as `pkgs/by-name/fl/flare/package.nix`.
```suggestion
buildEnv {
  name = "nix-prefetch-scripts";

  paths = [
    nix-prefetch-bzr
    nix-prefetch-cvs
    nix-prefetch-darcs
    nix-prefetch-git
    nix-prefetch-hg
    nix-prefetch-svn
    nix-prefetch-pijul
  ];

  meta = {
    description = "Collection of all the nix-prefetch-* scripts which may be used to obtain source hashes";
    maintainers = with lib.maintainers; [ bennofs ];
    platforms = lib.platforms.unix;
    mainProgram = "nix-prefetch-scripts";
```
