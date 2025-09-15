From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stack: requires Cabal < 3.12
Date: Mon, 15 Sep 2025 12:43:39 +0000
Message-ID: <443130.rc2348880086@nixpkgs.nixlore.dev>
In-Reply-To: <443130.rc2348777329@nixpkgs.nixlore.dev>
References: <443130@nixpkgs.nixlore.dev> <443130.rc2348777329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443130#discussion_r2348880086
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2198,6 +2198,70 @@ with haskellLib;
> [...]
> +              hash = "sha256-MVwYIvFwiuBx9r6QUR0dHejmsQxVI6KFoZlujSXYJPM=";
> +              includes = [
> +                "src/Stack/Prelude.hs"
> +                "src/Stack/Types/CompilerBuild.hs"
> +              ];
> +            }
> +          ))
> +        ];

As noted, this commit also changes some code relating to Cabal and I wasn't interested in trying to manually verify that this causes no change in behavior. stack can be sensitive to hpack and Cabal version changes which causes issues when using Nixpkgs stack and non Nixpkgs stack in the same project.
