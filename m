From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-devedition-unwrapped: 152.0b3 -> 153.0b11
Date: Mon, 13 Jul 2026 14:25:18 +0000
Message-ID: <540902.rc3571438998@nixpkgs.nixlore.dev>
In-Reply-To: <540902.rc3565246564@nixpkgs.nixlore.dev>
References: <540902@nixpkgs.nixlore.dev> <540902.rc3565246564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540902#discussion_r3571438998
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
> @@ -349,6 +349,22 @@ buildStdenv.mkDerivation {
>        # https://bugzilla.mozilla.org/show_bug.cgi?id=2046162
>        ./153-cbindgen-0.29.4-compat.patch
>      ]
> +    ++
> +      # Fixes `ld.lld: error: undefined symbol: FREEBL_GetVector`
> +      # https://bugzilla.mozilla.org/show_bug.cgi?id=2047651
> +      lib.optional

Nitpick: now it's not clear whether `++` applies to the parameter or the return value of `optionals`.
