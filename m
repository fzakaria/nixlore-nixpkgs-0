From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepwatcher: init at 2.2.1
Date: Sat, 01 Nov 2025 20:22:56 +0000
Message-ID: <455927.rc2483900609@nixpkgs.nixlore.dev>
In-Reply-To: <455927.r3407700316@nixpkgs.nixlore.dev>
References: <455927@nixpkgs.nixlore.dev> <455927.r3407700316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455927#discussion_r2483900609
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sleepwatcher/default.nix b/pkgs/os-specific/darwin/sleepwatcher/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildPhase = ''
> +    # Modern build: x86_64 and arm64 only (skip obsolete i386)
> +    if [ "$(uname -m)" = "arm64" ]; then
> +      $CC -O3 -mmacosx-version-min=10.4 -arch arm64 -o sleepwatcher sleepwatcher.c -framework IOKit -framework CoreFoundation
> +    else
> +      $CC -O3 -mmacosx-version-min=10.4 -arch x86_64 -o sleepwatcher sleepwatcher.c -framework IOKit -framework CoreFoundation
> +    fi

This is kinda horrifying and also I think technically wrong for cross. You should be able to replace the `if` with one command and conditionalize the `-arch` parameter on `stdenv.hostPlatform.isAarch64`, like so:

```suggestion
    $CC -O3 -mmacosx-version-min=10.4 -arch ${if stdenv.hostPlatform.isAarch64 then "arm64" else "x86_64"} -o sleepwatcher sleepwatcher.c -framework IOKit -framework CoreFoundation
