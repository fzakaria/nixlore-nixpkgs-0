From: "howtonotwin" <howtonotwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cc-wrapper: fix `import std` support with Clang + LLVM libc++
Date: Tue, 05 May 2026 08:47:10 +0000
Message-ID: <514323.rc3187109614@nixpkgs.nixlore.dev>
In-Reply-To: <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
References: <514323@nixpkgs.nixlore.dev> <514323.patch.f1be15e82a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514323#discussion_r3187109614
X-GitHub-Login: howtonotwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -554,6 +554,10 @@ stdenvNoCC.mkDerivation {
>      elif [ -e $ccPath/cpp${exeSuffix} ]; then
>        wrap ${targetPrefix}cpp $wrapper $ccPath/cpp${exeSuffix}
>      fi
> +
> +    if [ -e $ccPath/clang-scan-deps${exeSuffix} ]; then
> +      wrap ${targetPrefix}clang-scan-deps ${./clang-scan-deps-wrapper.sh} $ccPath/clang-scan-deps${exeSuffix}
> +    fi

It might be nicer to lift this conditional out of the shell script and into the Nix expression. That should also temper the mass rebuild!
