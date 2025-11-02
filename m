From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle{,_7,_8,_9}{,-unwrapped}: remove callPackage from all-packages.nix
Date: Sun, 02 Nov 2025 20:36:08 +0000
Message-ID: <436358.rc2484999098@nixpkgs.nixlore.dev>
In-Reply-To: <436358.rc2484997359@nixpkgs.nixlore.dev>
References: <436358@nixpkgs.nixlore.dev> <436358.rc2484997359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436358#discussion_r2484999098
X-GitHub-Login: numinit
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

Can probably do it similarly to how it was before to break the dependency on the meta. I'll put together another PR. A user mentioned overriding needing to be easier too barring a full wrapper replacement which we're doing in #449037
