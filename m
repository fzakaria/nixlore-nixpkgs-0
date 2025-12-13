From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Sat, 13 Dec 2025 13:38:52 +0000
Message-ID: <469788.rc2616313211@nixpkgs.nixlore.dev>
In-Reply-To: <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.patch.49bd3e5ef62c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2616313211
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/rke2/builder.nix b/pkgs/applications/networking/cluster/rke2/builder.nix
> @@ -134,20 +134,10 @@ buildGoModule (finalAttrs: {
> [...]
> -      {
> -        version = testers.testVersion {
> -          package = finalAttrs.finalPackage;
> -          version = "v${finalAttrs.version}";
> -        };
> -      }
> -      // moduleTests;
> +      lib.filterAttrs (name: _: lib.hasSuffix versionedPackage name) nixosTests.rke2.all;

Here as well, lets revert this
