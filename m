From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neo4j_4: init at 4.4.46
Date: Fri, 28 Nov 2025 18:43:29 +0000
Message-ID: <465533.rc2572301186@nixpkgs.nixlore.dev>
In-Reply-To: <465533.rc2572281953@nixpkgs.nixlore.dev>
References: <465533@nixpkgs.nixlore.dev> <465533.rc2572281953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465533#discussion_r2572301186
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neo4j_4/package.nix b/pkgs/by-name/ne/neo4j_4/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  lib,
> +  makeWrapper,
> +  openjdk11,
> +  stdenv,
> +  which,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "neo4j";

I've decided to use the unversioned pname since that's what packages like postgresql do (that's also where I took the `_4` notation from). This also seemed to fit https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming:
> For the `pname` attribute:
> It should be identical to the upstream package name.
