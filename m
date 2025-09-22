From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 16:48:55 +0000
Message-ID: <444470.rc2369392212@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369352731@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369352731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369392212
X-GitHub-Login: RossSmyth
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

Also unsure on coverage though.
