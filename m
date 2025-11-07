From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] firefox-{devedition,beta}-unwrapped: 144.0b9 -> 145.0b9
Date: Fri, 07 Nov 2025 13:57:22 +0000
Message-ID: <459417.rc2503687056@nixpkgs.nixlore.dev>
In-Reply-To: <459417.patch.fabc4f9c1167@nixpkgs.nixlore.dev>
References: <459417@nixpkgs.nixlore.dev> <459417.patch.fabc4f9c1167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459417#discussion_r2503687056
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -452,6 +455,7 @@ buildStdenv.mkDerivation {
>        (
>          stdenv.hostPlatform.isDarwin
>          && lib.versionAtLeast version "143"
> +        && lib.versionOlder version "145"

This line now is actully incorrect with the patch, probly the cause of the build issue
