From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [haskell-updates] stack: patch for semaphore-compat >= 2.0
Date: Thu, 02 Jul 2026 07:19:14 +0000
Message-ID: <534567.rc3511178003@nixpkgs.nixlore.dev>
In-Reply-To: <534567.patch.f479cbacabc1@nixpkgs.nixlore.dev>
References: <534567@nixpkgs.nixlore.dev> <534567.patch.f479cbacabc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534567#discussion_r3511178003
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -161,6 +161,46 @@ with haskellLib;
> [...]
> +      [
> +        # Bug fix that is also necessary for the following patches to apply
> +        (pkgs.fetchpatch {
> +          name = "stack-dep-without-main-library.patch";
> +          url = "https://github.com/commercialhaskell/stack/commit/591b6eb225b4cd2cfa4d282089fdb33e86bb14ad.patch";
> +          hash = "sha256-GTUBGZ1KWQii60Yt9JpKcwMkzuIuSTdKLGd3aM0jXWw=";
> +        })
> +        # FIXME(@sternenseemann): these URLs are not stable (yet)

Since these PRs will only be merged once a new stackage LTS release is made, I think we should probably not wait before merging this into, at least, haskell-updates.
