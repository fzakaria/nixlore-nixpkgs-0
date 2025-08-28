From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Move all stdenv lookups out of mkDerivation
Date: Thu, 28 Aug 2025 12:07:11 +0000
Message-ID: <431756.rc2307204448@nixpkgs.nixlore.dev>
In-Reply-To: <431756.rc2294113370@nixpkgs.nixlore.dev>
References: <431756@nixpkgs.nixlore.dev> <431756.rc2294113370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431756#discussion_r2307204448
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -521,9 +573,9 @@ let
>              # indeed more finely than Nix knows or cares about. The `system`
>              # attribute of `buildPlatform` matches Nix's degree of specificity.
>              # exactly.
> -            inherit (stdenv.buildPlatform) system;
> +            system = buildPlatformSystem;

Huh, it would be interesting to see the effect of such change. I thought that `inherit (x) y;` is strictly equivalent to `y = x.y`, and Nix doesn't try to optimise `x.y` at all.
