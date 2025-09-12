From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] echidna: 2.2.6 -> 2.2.7
Date: Fri, 12 Sep 2025 13:16:48 +0000
Message-ID: <442246.rc2344237587@nixpkgs.nixlore.dev>
In-Reply-To: <442246.patch.315801a9c53c@nixpkgs.nixlore.dev>
References: <442246@nixpkgs.nixlore.dev> <442246.patch.315801a9c53c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442246#discussion_r2344237587
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ec/echidna/package.nix b/pkgs/by-name/ec/echidna/package.nix
> @@ -3,24 +3,34 @@
> [...]
> +  patches = [
> +    # Fix build with GHC 9.10
> +    # https://github.com/crytic/echidna/pull/1446
> +    (fetchpatch {
> +      url = "https://github.com/crytic/echidna/commit/1b498bdb8c86d8297aa34de8f48b6dce2f4dd84d.patch";
> +      hash = "sha256-JeKPv2Q2gIt1XpI81XPFu80/x8QcOI4k1QN/mTf+bqk=";
> +    })
> +  ];

This is from a PR, which might change anytime.

The [contribution guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#patches) ask for more stable patches:

> When adding patches in this manner you should be reasonably sure that the used URL is stable. Patches referencing open pull requests will change when the PR is updated and code forges (such as GitHub) usually garbage collect commits that are no longer reachable due to rebases/amends.

Since you seem to be involved upstream as well, it shouldn't be hard to get this into a stage that can be merged into master?
