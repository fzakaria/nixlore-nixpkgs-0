From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:36:11 +0000
Message-ID: <444470.rc2369812011@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369352731@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369352731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369812011
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -478,7 +482,12 @@ let
> [...]
>            nativeBuildInputs
>            ++ optional separateDebugInfo' ../../build-support/setup-hooks/separate-debug-info.sh
> -          ++ optional isWindows ../../build-support/setup-hooks/win-dll-link.sh
> +          ++ optional isWindows (
> +            if isCygwin then
> +              ../../build-support/setup-hooks/cygwin-dll-link.sh
> +            else
> +              ../../build-support/setup-hooks/win-dll-link.sh

The problem is, since it's cross compilation, it would be very easy for me to break something at runtime, which can only be reproduced on windows (or _maybe_ wine).

I'll try to sort it out, but I mostly did this out of an abundance of caution, and with the expectation that the dll linker would evolve into something that is usable on other windows platforms.
