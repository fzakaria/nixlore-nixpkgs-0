From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/trivial-builders: use structuredAttrs instead of passAsFile
Date: Sun, 22 Mar 2026 12:28:40 +0000
Message-ID: <498935.rc2971467043@nixpkgs.nixlore.dev>
In-Reply-To: <498935.rc2930473955@nixpkgs.nixlore.dev>
References: <498935@nixpkgs.nixlore.dev> <498935.rc2930473955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498935#discussion_r2971467043
X-GitHub-Login: SFrijters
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

I think I see what you mean, going to run a quick test.
