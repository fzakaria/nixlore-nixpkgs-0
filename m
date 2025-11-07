From: "virusdave" <virusdave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepwatcher: init at 2.2.1
Date: Fri, 07 Nov 2025 14:08:17 +0000
Message-ID: <455927.rc2503740751@nixpkgs.nixlore.dev>
In-Reply-To: <455927.rc2483900609@nixpkgs.nixlore.dev>
References: <455927@nixpkgs.nixlore.dev> <455927.rc2483900609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455927#discussion_r2503740751
X-GitHub-Login: virusdave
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

Much nicer :)
