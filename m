From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 10:45:56 +0000
Message-ID: <436358.rc2296609427@nixpkgs.nixlore.dev>
In-Reply-To: <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296609427
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -1,12 +1,107 @@
> [...]
> +            extraArgs = [
> +              "--url=https://github.com/gradle/gradle"
> +              # Gradle’s .0 releases are tagged as `vX.Y.0`, but the actual
> +              # release version omits the `.0`, so we’ll wanto to only capture
> +              # the version up but not including the the trailing `.0`.
> +              "--version-regex=^v(\\d+\\.\\d+(?:\\.[1-9]\\d?)?)(\\.0)?$"
> +            ];
> +          };

You might be able to get rid of `updateAttrPath` by adding the updateScript conditionally based on whether `finalAttrs.finalPackage == gradle`, where gradle is an argument to `gen` passed via callPackage. If that creates infinite recursion, then maybe you'd need to compare outpaths of both.
