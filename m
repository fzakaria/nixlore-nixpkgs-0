From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Mon, 10 Nov 2025 09:07:29 +0000
Message-ID: <459340.rc2509429527@nixpkgs.nixlore.dev>
In-Reply-To: <459340.rc2508154054@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.rc2508154054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2509429527
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-lsp/default.nix b/pkgs/development/python-modules/pytest-lsp/default.nix
> @@ -3,28 +3,28 @@
> [...]
>  
>    build-system = [
>      hatchling
>    ];
>  
>    dependencies = [
> -    pygls
> +    pygls_2

Right I forgot about transitive dependencies! Indeed in a `preBuild` I managed to identify `packaging` in the closure. And also using `nix why-depends --derivation --all -Lf. python3.pkgs.{pytest-lsp,packaging}`.

I fixed this.
