From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cmake: setup-hooks: take structural `cmakeEntries`
Date: Wed, 03 Jun 2026 07:42:55 +0000
Message-ID: <442017.rc3346754641@nixpkgs.nixlore.dev>
In-Reply-To: <442017.rc3344851439@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev> <442017.rc3344851439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017#discussion_r3346754641
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh
> @@ -1,14 +1,146 @@
> [...]
>      addToSearchPath NIXPKGS_CMAKE_PREFIX_PATH $1
>  }
>  
> +# https://cmake.org/cmake/help/book/mastering-cmake/cmake/Help/guide/user-interaction/index.html#setting-variables-on-the-command-line
> +# https://cmake.org/cmake/help/latest/manual/cmake-language.7.html#cmake-language-variables
> +# https://cmake.org/cmake/help/latest/manual/cmake-variables.7.html
> +# https://cmake.org/cmake/help/book/mastering-cmake/chapter/CMake%20Cache.html
> +declare -gA cmakeEntries

> The hashmap `cmakeEntries` is a concept introduced in this PR, not upstream, right?

Yes.

> Tbh not quite sure what these references being attached to the declaration of cmakeEntries are supposed to suggest.

Those are upstream documentation for the concept of CMake variable, CMake variable cache, and the `-D` flags.

Any suggestion to make it more understandable?
