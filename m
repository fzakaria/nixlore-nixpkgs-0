From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: disable getopt-gnu/posix tests on gnu -> musl cross
Date: Thu, 16 Oct 2025 16:09:39 +0000
Message-ID: <451147.rc2436606431@nixpkgs.nixlore.dev>
In-Reply-To: <451147.rc2436555378@nixpkgs.nixlore.dev>
References: <451147@nixpkgs.nixlore.dev> <451147.rc2436555378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451147#discussion_r2436606431
X-GitHub-Login: MatthewCroughan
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

It seems obvious given how it appears above for FreeBSD too. The logical `if (stdenv.buildPlatform.isGnu && stdenv.hostPlatform.isMusl)` already serves the function of that comment IMO
