From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Fri, 13 Mar 2026 10:57:32 +0000
Message-ID: <498935.rc2930473955@nixpkgs.nixlore.dev>
In-Reply-To: <498935.patch.3f8bb455ddcc@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev> <498935.patch.3f8bb455ddcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#discussion_r2930473955
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -400,18 +404,18 @@ rec {
> [...]
>            mainProgram = pname;
>          };
>        }
>        ''
>          n=$out/bin/${pname}
>          mkdir -p "$(dirname "$n")"
> -        mv "$codePath" code.c
> +        echo -n "$code" > code.c

Have you considered limiting the PR content to these diff hunks?
