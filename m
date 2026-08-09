From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] generic-stack-builder: fix error when using default extraArgs with buildStackProject
Date: Sun, 09 Aug 2026 09:16:56 +0000
Message-ID: <550320.rc3743287654@nixpkgs.nixlore.dev>
In-Reply-To: <550320.patch.f7193dabcad3@nixpkgs.nixlore.dev>
References: <550320@nixpkgs.nixlore.dev> <550320.patch.f7193dabcad3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550320#discussion_r3743287654
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
> @@ -12,7 +12,7 @@
>  {
>    buildInputs ? [ ],
>    nativeBuildInputs ? [ ],
> -  extraArgs ? [ ],
> +  extraArgs ? "",

Instead of changing the interface from a list to a space separated string, I think we should do the opposite and do `STACK_IN_NIX_EXTRA_ARGS = toString extraArgs;`.

This probably was intended that way and just broke when things were moved to `env`.
