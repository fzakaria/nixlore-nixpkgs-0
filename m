From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Heroic: fix helper programs
Date: Wed, 13 Aug 2025 21:44:32 +0000
Message-ID: <432183.rc2274715430@nixpkgs.nixlore.dev>
In-Reply-To: <432183.rc2273160220@nixpkgs.nixlore.dev>
References: <432183@nixpkgs.nixlore.dev> <432183.rc2273160220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432183#discussion_r2274715430
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comet-gog_0_2_0/package.nix b/pkgs/by-name/co/comet-gog_0_2_0/package.nix
> @@ -0,0 +1,24 @@
> +{
> +  comet-gog,
> +  rustPlatform,
> +  fetchFromGitHub,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  inherit (comet-gog) pname;

I'd rather keep this `inherit`, since we still want to reuse `comet-gog.meta` further down the file.
