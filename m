From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 23:08:10 +0000
Message-ID: <513858.rc3214020280@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213730344@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213730344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3214020280
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -468,24 +468,44 @@ let
> [...]
> -        );
> +        buildBuildOutputs =
> +          if depsBuildBuild == [ ] then
> +            [ ]
> +          else
> +            map (drv: getDev drv.__spliced.buildBuild or drv) (
> +              checkDependencyList "depsBuildBuild" depsBuildBuild
> +            );

Yeah, I’m fine with that. I don’t love the `if someDeps == [ ]` repetition, but hopefully we can streamline this later.

Do you feel like opening a PR to add a warning for list dependencies? I think we could land that for 26.05 and then break it after branch‐off.
