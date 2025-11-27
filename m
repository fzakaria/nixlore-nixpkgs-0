From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] helix: build tree-sitter grammars from source
Date: Thu, 27 Nov 2025 12:38:22 +0000
Message-ID: <452275.rc2568475355@nixpkgs.nixlore.dev>
In-Reply-To: <452275@nixpkgs.nixlore.dev>
References: <452275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452275#discussion_r2568475355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/helix/grammars.nix b/pkgs/by-name/he/helix/grammars.nix
> @@ -0,0 +1,73 @@
> [...]
> +        if [[ -e src/scanner.cc ]]; then
> +          $CXX -c src/scanner.cc -o scanner.o $FLAGS
> +        elif [[ -e src/scanner.c ]]; then
> +          $CC -c src/scanner.c -o scanner.o $FLAGS
> +        fi
> +
> +        $CC -c src/parser.c -o parser.o $FLAGS
> +        $CXX -shared -o $NAME.so *.o

The file extension should also be removed here. Probably stdenv.targetPlatform.extensions.sharedLibrary should be put on a let in.
