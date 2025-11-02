From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 02 Nov 2025 20:50:24 +0000
Message-ID: <436358.rc2485010468@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2484997359@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2484997359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2485010468
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -1,12 +1,111 @@
> [...]
> +                    echo "Error: Expected '${javaVersion}', to start with '$actual'" >&2
> +                    exit 1
> +                  fi
> +                '';
> +          }
> +          // gradle.tests;
> +        }
> +        // lib.optionalAttrs (this-gradle-unwrapped == gradle-unwrapped) {

my proposed fix in https://github.com/NixOS/nixpkgs/pull/457900
