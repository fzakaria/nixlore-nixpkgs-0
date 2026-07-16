From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-beta-unwrapped: 152.0b10 -> 153.0b13; firefox-devedition-unwrapped: 153.0b11 -> 153.0b13
Date: Thu, 16 Jul 2026 20:49:13 +0000
Message-ID: <537915.rc3598819462@nixpkgs.nixlore.dev>
In-Reply-To: <537915.rc3598636128@nixpkgs.nixlore.dev>
References: <537915@nixpkgs.nixlore.dev> <537915.rc3598636128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537915#discussion_r3598819462
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -349,24 +349,6 @@ buildStdenv.mkDerivation {
> [...]
>      ]
> -    ++
> -      # Fixes `ld.lld: error: undefined symbol: FREEBL_GetVector`
> -      # https://bugzilla.mozilla.org/show_bug.cgi?id=2047651
> -      lib.optionals
> -        (
> -          lib.versionAtLeast version "153"
> -          && lib.versionOlder version "154"

🤦 I really thought it would, and just now I went to double-check and `lib.versionOlder "153.0" "153.0b13"` is not, in fact, false. I guess it's only "pre" that gets that treatment.

Okay, never mind me.
