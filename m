From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.meta-types: add binary either/both combinators
Date: Fri, 03 Jul 2026 21:27:52 +0000
Message-ID: <537659.rc3521893335@nixpkgs.nixlore.dev>
In-Reply-To: <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
References: <537659@nixpkgs.nixlore.dev> <537659.patch.45ecf43c516f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537659#discussion_r3521893335
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -304,53 +304,35 @@ let
> [...]
>        mainProgram = str;
>        longDescription = str;
>        branch = str;
> -      homepage = union [
> -        (listOf str)
> -        str
> -      ];
> +      homepage = either (listOf str) str;

Nit - str is more common than listOf str, so we can put it first for the happy path.
