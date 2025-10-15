From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 16:46:57 +0000
Message-ID: <450602.rc2433316302@nixpkgs.nixlore.dev>
In-Reply-To: <450602.rc2433104825@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.rc2433104825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433316302
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keymap-drawer/default.nix b/pkgs/development/python-modules/keymap-drawer/default.nix
> @@ -47,16 +44,7 @@ buildPythonPackage {
> [...]
> -    (tree-sitter.overrideAttrs rec {
> -      version = "0.24.0";
> -      src = fetchPypi {
> -        inherit version;
> -        inherit (tree-sitter) pname;
> -        hash = "sha256-q9la9lyi9Pfso1Y0M5HtZp52Tzd0i1NSlG8A9/x45zQ=";
> -      };
> -    })

Roughly a year ago, I encountered this pattern of putting a conditional `meta.broken` attribute, along with the requirement to use a `packageOverrides` for the full Python set, and I was too perplexed. See:

https://discourse.nixos.org/t/several-comments-about-priorities-and-new-policies-in-the-python-ecosystem/51790#how-to-deal-with-multiple-versions-of-packages-4

With a less common package such as `tree-sitter` and only `keymap-drawer` requiring an old version of it, there's a low potential (in comparison to Numpy) for a breakage due to mixed `tree-sitter` versions.

Another case where this pattern is still used today, is with `linien-*` packages, which still require `numpy_1`, due to [reasons outside Nixpkgs' control](https://github.com/NixOS/nixpkgs/blob/6af7fdb07346412b740fdf718f8372f979116367/pkgs/development/python-modules/linien-common/default.nix#L62-L91).
