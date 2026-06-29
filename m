From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Mon, 29 Jun 2026 22:50:06 +0000
Message-ID: <535889.rc3495135125@nixpkgs.nixlore.dev>
In-Reply-To: <535889.rc3495122449@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev> <535889.rc3495122449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#discussion_r3495135125
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
> @@ -35,6 +44,7 @@ let
>      variant:
>      callPackage ./generic.nix {
>        inherit (variant) version hash;
> +      knownVulnerabilities = variant.knownVulnerabilities or [ ];

I initially had `knownVulnerabilities ? [ ]` in `generic.nix` but because of the way it's called here that didn't work. But I guess the default could be set in both places.
