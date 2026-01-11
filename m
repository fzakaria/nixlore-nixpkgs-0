From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.posix-waitpid: unbreak
Date: Sun, 11 Jan 2026 10:25:09 +0000
Message-ID: <478857.rc2679415690@nixpkgs.nixlore.dev>
In-Reply-To: <478857.patch.3d9b17a5d7cd@nixpkgs.nixlore.dev>
References: <478857@nixpkgs.nixlore.dev> <478857.patch.3d9b17a5d7cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478857#discussion_r2679415690
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1703,6 +1740,20 @@ with haskellLib;
>      (appendPatches [ ./patches/pattern-arrows-add-fix-import.patch ])
>    ];
>  
> +  # posix-waitpid - Fix CPid constructor import and version bounds
> +  # Broken since 2011 (GHC 7.4+), marked broken in nixpkgs since 2016
> +  posix-waitpid = lib.pipe super.posix-waitpid [

Is there an upstream issue and or PR that we can link to? If not, can we create one? Would be a shame to just hide a fix like that in Nixpkgs only with no way forward to upstream it, ever.
