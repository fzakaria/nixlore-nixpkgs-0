From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] xtb/Grimme updates
Date: Fri, 13 Nov 2026 11:57:18 +0000
Message-ID: <585531.rc4562971256@nixpkgs.nixlore.dev>
In-Reply-To: <585531.rc4550402225@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev> <585531.rc4550402225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531#discussion_r4562971256
X-GitHub-Login: sheepforce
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

Rewrote the tests for tblite. They run now everything except the flaky xtbml* tests, that caused troubles previously.
