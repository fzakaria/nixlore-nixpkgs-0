From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: make `allowBroken` actully allow everything marked as broken
Date: Wed, 24 Jun 2026 16:55:38 +0000
Message-ID: <534854.rc3468829864@nixpkgs.nixlore.dev>
In-Reply-To: <534854.rc3468685944@nixpkgs.nixlore.dev>
References: <534854@nixpkgs.nixlore.dev> <534854.rc3468685944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534854#discussion_r3468829864
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/problems.nix b/pkgs/stdenv/generic/problems.nix
> @@ -118,16 +118,12 @@ rec {
> [...]
> -          allowBroken = config.allowBroken || builtins.getEnv "NIXPKGS_ALLOW_BROKEN" == "1";
> -
>            allowBrokenPredicate =
>              lib.warnIf (lib.oldestSupportedReleaseIsAtLeast 2605)
>                "config.allowBrokenPredicate is deprecated, use config.problems.handlers.myPackage.broken = \"warn\" for individual packages instead."
>                config.allowBrokenPredicate;
>          in
> -        if allowBroken then

It used to not do that until I fixed it in #519600 - but yes, you're right. Just confirmed myself.
