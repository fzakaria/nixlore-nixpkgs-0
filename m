From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difftastic: 0.64.0 -> 0.65.0
Date: Thu, 09 Oct 2025 13:12:13 +0000
Message-ID: <445711.c3385814631@nixpkgs.nixlore.dev>
In-Reply-To: <445711@nixpkgs.nixlore.dev>
References: <445711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445711#issuecomment-3385814631
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seemingly didn't fix https://github.com/NixOS/nixpkgs/pull/431493 for me on Asahi+NixOS.
```command
> difft --version
<jemalloc>: Unsupported system page size
<jemalloc>: Unsupported system page size
memory allocation of 4 bytes failed
[1]    10623 abort (core dumped)  difft --version
> readlink -f $(which difft)
/nix/store/z862h6ly9w8gn6lhm1cijmz5cf54g3ig-difftastic-0.65.0/bin/difft
```
I still need my overlay
```nix
# workaround for jemalloc page sizes on Asahi Linux
difftastic = prev.difftastic.overrideAttrs (
  lib.optionalAttrs (final.stdenv.system == "aarch64-linux") {
    JEMALLOC_SYS_WITH_LG_PAGE = 16;
  }
);
```
which fixes it :thinking:
