From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix merge order of env attributes
Date: Mon, 23 Feb 2026 07:15:51 +0000
Message-ID: <492019.rc2839380768@nixpkgs.nixlore.dev>
In-Reply-To: <492019.patch.15a1a072ba4a@nixpkgs.nixlore.dev>
References: <492019@nixpkgs.nixlore.dev> <492019.patch.15a1a072ba4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492019#discussion_r2839380768
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
> @@ -216,14 +216,18 @@ lib.extendMkDerivation {
> [...]
>  
>          GO111MODULE = "on";
>          GOTOOLCHAIN = "local";
>  
>          CGO_ENABLED = args.env.CGO_ENABLED or go.CGO_ENABLED;
> -
> +      }
> +      // (args.env or { })

We shouldn't do this. This would allow users to overwrite G111MODULE, GOTOOLCHAIN etc, which shouldn't be the case.
