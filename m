From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: follow-up performance improvements
Date: Sat, 09 May 2026 22:55:23 +0000
Message-ID: <513858.rc3214008737@nixpkgs.nixlore.dev>
In-Reply-To: <513858.rc3213730344@nixpkgs.nixlore.dev>
References: <513858@nixpkgs.nixlore.dev> <513858.rc3213730344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513858#discussion_r3214008737
X-GitHub-Login: llakala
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

Ah, you're right. Ugh, this is annoying - we need a good way to call recursively deeper without having the index in the main loop. Honestly, I'm tempted to wait until we deprecate nested lists, because this would suddenly become much easier to write.
