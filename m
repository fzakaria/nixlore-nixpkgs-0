From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMozillaMach: migrate into build-support
Date: Wed, 30 Jul 2025 15:41:58 +0000
Message-ID: <429410.rc2243122362@nixpkgs.nixlore.dev>
In-Reply-To: <429410.rc2240791954@nixpkgs.nixlore.dev>
References: <429410@nixpkgs.nixlore.dev> <429410.rc2240791954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429410#discussion_r2243122362
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -319,6 +319,9 @@ buildStdenv.mkDerivation {
>      ++ lib.optionals (lib.versionAtLeast version "139" && lib.versionOlder version "142") [
>        ./139-relax-apple-sdk.patch
>      ]
> +    ++ lib.optionals (lib.versionAtLeast version "142") [

Because I don't want to be blocked by multiline sed expressions during updates, when I can just make the change in the firefox source tree and retrieve the diff.
