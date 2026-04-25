From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocis: apply patch to fix broken kopano tarball, migrate to fetcherVersion = 3
Date: Sat, 25 Apr 2026 08:40:26 +0000
Message-ID: <513204.rc3141716748@nixpkgs.nixlore.dev>
In-Reply-To: <513204.patch.015bf6d0070b@nixpkgs.nixlore.dev>
References: <513204@nixpkgs.nixlore.dev> <513204.patch.015bf6d0070b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513204#discussion_r3141716748
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocis/package.nix b/pkgs/by-name/oc/ocis/package.nix
> @@ -36,11 +37,20 @@ buildGoModule rec {
> [...]
> +    };
> +    patches = [
> +      # Remove the kpop dependency, whose upstream tarball
> +      # (https://download.kopano.io/community/kapp:/kpop-2.2.0.tgz) is no longer
> +      # available. Adapted from the upstream fix in v8.0.1
> +      # (https://github.com/owncloud/ocis/pull/12043).
> +      ./remove-kpop.patch
> +    ];

You can also supply the patches in the derivation itself and inherit `patches` in `fetchPnpmDeps` below
