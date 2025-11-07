From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] firefox-{devedition,beta}-unwrapped: 144.0b9 -> 145.0b9
Date: Fri, 07 Nov 2025 14:19:55 +0000
Message-ID: <459417.rc2503790302@nixpkgs.nixlore.dev>
In-Reply-To: <459417.patch.fabc4f9c1167@nixpkgs.nixlore.dev>
References: <459417@nixpkgs.nixlore.dev> <459417.patch.fabc4f9c1167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459417#discussion_r2503790302
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -318,12 +318,15 @@ buildStdenv.mkDerivation {
> [...]
>          (
> -          lib.versionAtLeast version "141.0.2"
> +          (lib.versionAtLeast version "141.0.2" && lib.versionOlder version "145.0")
>            || (lib.versionAtLeast version "140.2.0" && lib.versionOlder version "141.0")
>          )
>          [
>            ./142-relax-apple-sdk.patch
>          ]

This whole thing is gone on staging-next. Should have gotten backported.

f2895523473dab52d67d77779511177d288fab61

Except master has 15.5 and release-25.05 has 15.2, so maybe not.
