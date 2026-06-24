From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] config: make `allowBroken` actully allow everything marked as broken
Date: Wed, 24 Jun 2026 16:48:45 +0000
Message-ID: <534854.rc3468791208@nixpkgs.nixlore.dev>
In-Reply-To: <534854.rc3468685944@nixpkgs.nixlore.dev>
References: <534854@nixpkgs.nixlore.dev> <534854.rc3468685944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534854#discussion_r3468791208
X-GitHub-Login: jopejoe1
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

Should that not already be the case when the `handler` is set to `ignore`? If not i would be very concerned about adding any new `automaticProblems` to the list.
