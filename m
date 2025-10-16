From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable getopt-gnu/posix tests on gnu -> musl cross
Date: Thu, 16 Oct 2025 15:54:30 +0000
Message-ID: <451147.rc2436555378@nixpkgs.nixlore.dev>
In-Reply-To: <451147.patch.42364f3a0fcf@nixpkgs.nixlore.dev>
References: <451147@nixpkgs.nixlore.dev> <451147.patch.42364f3a0fcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451147#discussion_r2436555378
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/diffutils/default.nix b/pkgs/tools/text/diffutils/default.nix
> @@ -58,6 +58,11 @@ stdenv.mkDerivation rec {
> [...]
>          sed -i -E 's:test-time::g' gnulib-tests/Makefile.in
>        ''
> +    else if (stdenv.buildPlatform.isGnu && stdenv.hostPlatform.isMusl) then
> +      ''
> +        sed -i -E 's:test-getopt-gnu::g' gnulib-tests/Makefile.in
> +        sed -i -E 's:test-getopt-posix::g' gnulib-tests/Makefile.in
> +      ''
>      else

Should we comment the bug and a description of why ?
