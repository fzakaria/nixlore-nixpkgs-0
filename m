From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-devedition-unwrapped: 152.0b3 -> 153.0b11
Date: Sat, 11 Jul 2026 23:34:05 +0000
Message-ID: <540902.rc3565246564@nixpkgs.nixlore.dev>
In-Reply-To: <540902.patch.0374b4e5acc7@nixpkgs.nixlore.dev>
References: <540902@nixpkgs.nixlore.dev> <540902.patch.0374b4e5acc7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540902#discussion_r3565246564
X-GitHub-Login: mweinelt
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

Strong preference for optionals, always. It forces the condition and the element into a clear layout.
