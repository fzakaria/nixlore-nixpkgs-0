From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Thu, 12 Nov 2026 12:26:36 +0000
Message-ID: <585531.rc4550402225@nixpkgs.nixlore.dev>
In-Reply-To: <585531.patch.9ef991d979f8@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.patch.9ef991d979f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4550402225
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
> @@ -96,11 +117,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
> -  checkFlags = [
> -    "-j1" # Tests hang when multiple are run in parallel
> -  ];
> +  checkPhase = ''
> +    runHook preCheck
> +    # Only run unit tests: the cli and api suites include ddX-dependent solvation
> +    # tests that fail without the ddX library (not packaged in nixpkgs), and the

ddx is packaged now?
