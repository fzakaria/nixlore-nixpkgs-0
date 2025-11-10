From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsp-tree-sitter: 0.0.18 -> 0.1.1
Date: Mon, 10 Nov 2025 08:50:29 +0000
Message-ID: <459340.rc2509358287@nixpkgs.nixlore.dev>
In-Reply-To: <459340.rc2508154054@nixpkgs.nixlore.dev>
References: <459340@nixpkgs.nixlore.dev> <459340.rc2508154054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459340#discussion_r2509358287
X-GitHub-Login: GaetanLepage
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

According to me, there are only two possibilities:
1. The dependency is actually not needed (but in this case, `pythonRuntimeDepsCheckHook` should fail)
2. It ends up in the closure through a transitive dependency

In general, if the plugin lists another plugin as a dependency, then we should add it to the derivation, even if it technically works without it.
