From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 24 Aug 2025 10:41:52 +0000
Message-ID: <436358.rc2296608212@nixpkgs.nixlore.dev>
In-Reply-To: <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.patch.0996bd37f3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2296608212
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -219,119 +317,28 @@ rec {
>          // meta;
>      });
>  
> +  # Calls the generated Gradle package with default arguments.
> +  gen' = args: callPackage (gen args) { };
> +in

I think, now that `wrapGradle` is not a top-level thing anymore (very good!!), you could just use `callPackages` (plural) from all-packages.nix?

(That would probably need to change things even more, though, so maybe too much for here)
