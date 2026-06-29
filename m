From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Mon, 29 Jun 2026 22:46:44 +0000
Message-ID: <535889.rc3495122449@nixpkgs.nixlore.dev>
In-Reply-To: <535889.patch.2e0bb4a32507@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev> <535889.patch.2e0bb4a32507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#discussion_r3495122449
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -35,6 +44,7 @@ let
>      variant:
>      callPackage ./generic.nix {
>        inherit (variant) version hash;
> +      knownVulnerabilities = variant.knownVulnerabilities or [ ];

This should have been in the generic.nix as it is now kinda hard if not impossible for out of tree consumers to construct a pinned pnpm version to keep hashes stable and allow a flake to be consumed as a library with overriden nixpkgs.
