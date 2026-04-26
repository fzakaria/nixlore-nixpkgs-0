From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv.mkDerivation: small performance wins
Date: Sun, 26 Apr 2026 21:07:08 +0000
Message-ID: <513729.rc3144167206@nixpkgs.nixlore.dev>
In-Reply-To: <513729.rc3144067737@nixpkgs.nixlore.dev>
References: <513729@nixpkgs.nixlore.dev> <513729.rc3144067737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513729#discussion_r3144167206
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -589,19 +596,19 @@ let
> [...]
> -          buildInputs = elemAt (elemAt dependencies 1) 1;
> -          depsTargetTarget = head (elemAt dependencies 2);
> +          depsBuildBuild = head buildDependencies;
> +          nativeBuildInputs = elemAt buildDependencies 1;
> +          depsBuildTarget = elemAt buildDependencies 2;
> +          depsHostHost = head hostDependencies;
> +          buildInputs = elemAt hostDependencies 1;
> +          depsTargetTarget = head targetDependencies;

> (Formatter is unhappy.)

Fixed, _sigh_. I should setup precommit hooks.

> I wonder if you would get benefit from inlining the maps into checkDependencyList, which already does its own deep maps and constructs lists only to have them consumed again.

Smart idea. I'll save it for a future PR (I've already got another branch for stuff that I noticed in other files).

> As in, because allPropagatedDependencies is only used on Darwin? (allDependencies is used there too.)

Yep. From a previous PR from `optionalAttrs` -> nullable attribute names, the `all.*Dependencies` variants were actually being computed multiple times, since they no longer shared `let` variables. I thought it was better to give everyone two more let variables than make Darwin do concatLists on the same lists.
