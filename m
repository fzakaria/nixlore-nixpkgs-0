From: "pilz0" <pilz0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aks-mcp-server: init at v0.0.08
Date: Tue, 23 Sep 2025 05:58:18 +0000
Message-ID: <443662.rc2371240926@nixpkgs.nixlore.dev>
In-Reply-To: <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
References: <443662@nixpkgs.nixlore.dev> <443662.patch.7d75b5a7cda6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443662#discussion_r2371240926
X-GitHub-Login: pilz0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ak/aks-mcp-server/package.nix b/pkgs/by-name/ak/aks-mcp-server/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  pname = "aks-mcp-server";
> +  version = "0.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "Azure";
> +    repo = "aks-mcp";
> +    rev = "v${finalAttrs.version}";
> +    hash = "sha256-pwwMyPRpyc89BQ9c1B8dxWyI06QX0iHNiH79xvilMlQ=";

Ofborg and my local build are both failing because of a hash missmatch (https://logs.ofborg.org/?key=nixos/nixpkgs.443662&attempt_id=14d9de87-48a2-423f-ba14-aefb5b9c7d82) or
```
$ nix build --file /nix/store/jag8512m0hv88qlz6ymqwg6jl3b11j2a-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/marie/.cache/nixpkgs-review/pr-443662-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-27909-0/tmp7e5imex2' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/marie/.cache/nixpkgs-review/pr-443662-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-27909-0/tmp0row8h9i.nix --argstr attrs-path /home/marie/.cache/nixpkgs-review/pr-443662-2/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: hash mismatch in fixed-output derivation '/nix/store/xxg011kw2hmvcxvhvfl2y3vccddlq6nq-source.drv':
         specified: sha256-pwwMyPRpyc89BQ9c1B8dxWyI06QX0iHNiH79xvilMlQ=
            got:    sha256-DLdNMMsBu/FpE1+39vydWLAXrotIeQ7xjnaFBYsovQQ=
error: 1 dependencies of derivation '/nix/store/5cpyphzks29gi20hfsvbbqlpvbqwrp81-aks-mcp-server-0.0.8-go-modules.drv' failed to build
error: 2 dependencies of derivation '/nix/store/rsg3f1lx9784zp80w8fvys8h4mksjaq2-aks-mcp-server-0.0.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yyqxgcyh8pdyyd7xzq848yikna4sh6l1-review-shell.drv' failed to build

```
```suggestion
    hash = "sha256-DLdNMMsBu/FpE1+39vydWLAXrotIeQ7xjnaFBYsovQQ=";
```
