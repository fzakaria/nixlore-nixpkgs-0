From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter: run tests by using GH source
Date: Wed, 15 Oct 2025 15:47:59 +0000
Message-ID: <450602.rc2433104825@nixpkgs.nixlore.dev>
In-Reply-To: <450602.patch.447150af5019@nixpkgs.nixlore.dev>
References: <450602@nixpkgs.nixlore.dev> <450602.patch.447150af5019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450602#discussion_r2433104825
X-GitHub-Login: MattSturgeon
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

Now that your override is only touching `python3Packages.tree-sitter` (rather than needing to overlay `python3.pkgs` as a whole), what is the advantage of moving the override out of the python-modules package and into the top-level package?
