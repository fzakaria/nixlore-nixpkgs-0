From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starpls: 0.1.21 -> 0.1.22-unstable-2025-12-30
Date: Sat, 16 Aug 2025 02:16:16 +0000
Message-ID: <432618.rc2280141062@nixpkgs.nixlore.dev>
In-Reply-To: <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
References: <432618@nixpkgs.nixlore.dev> <432618.patch.c9970bdb9274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432618#discussion_r2280141062
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
> @@ -31,7 +30,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      tests.version = testers.testVersion {
>        package = finalAttrs.finalPackage;
>        command = "starpls version";
> -      version = "v${finalAttrs.version}";
> +      version = "v${
> +        lib.strings.substring 0 (builtins.stringLength finalAttrs.version - 6) finalAttrs.version

Is this now still correct?
