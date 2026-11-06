From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentofu, terraform: refactor, use finalAttrs pattern
Date: Fri, 06 Nov 2026 08:26:51 +0000
Message-ID: <582657.rc4490453624@nixpkgs.nixlore.dev>
In-Reply-To: <582657.patch.dbabdfd988ef@nixpkgs.nixlore.dev>
References: <582657@nixpkgs.nixlore.dev> <582657.patch.dbabdfd988ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582657#discussion_r4490453624
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentofu/package.nix b/pkgs/by-name/op/opentofu/package.nix
> @@ -5,197 +5,156 @@
> [...]
> -            #    exactly is being changed.
> -            #
> -            # 3. Specifying overrides on the wrapper is unsupported.
> -            #
> -            # See nixpkgs#158620 for details.
> -            overrideDerivation = f: (pluggable (opentofu.overrideDerivation f)).withPlugins plugins;
> -            overrideAttrs = f: (pluggable (opentofu.overrideAttrs f)).withPlugins plugins;
> -            override = x: (pluggable (opentofu.override x)).withPlugins plugins;

This is still needed.

`finalAttrs` solves *some* problems out of the box, but only in the context of a single derivation.

The current code on `master` does a good job at solving the problem, insofar as this is possible without taking apart `mkDerivation`.
