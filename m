From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libhwy: split in several outputs and enable shared libs
Date: Sat, 29 Aug 2026 11:15:23 +0000
Message-ID: <557544.rc3886449952@nixpkgs.nixlore.dev>
In-Reply-To: <557544.patch.bdc960ea0c71@nixpkgs.nixlore.dev>
References: <557544@nixpkgs.nixlore.dev> <557544.patch.bdc960ea0c71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557544#discussion_r3886449952
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libhwy/package.nix b/pkgs/by-name/li/libhwy/package.nix
> @@ -5,19 +5,44 @@
> [...]
> +    substituteInPlace CMakeLists.txt --replace-fail "$(
> +      printf "\n%s\n%s\n%s\n%s\n" \
> +        'install(TARGETS hwy_contrib EXPORT hwy_targets' \
> +        '  LIBRARY DESTINATION "''${CMAKE_INSTALL_LIBDIR}"' \
> +        '  ARCHIVE DESTINATION "''${CMAKE_INSTALL_LIBDIR}"' \
> +        '  RUNTIME DESTINATION "''${CMAKE_INSTALL_BINDIR}")'
> +    )" "$(
> +      printf "\n%s\n%s%s%s\n%s%s%s\n%s%s%s\n" \

This is honestly quite confusing. Especially when including the 4 levels of quoting nesting above. How about a patch instead?
