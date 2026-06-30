From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.11.1 -> 1.11.1-unstable-2026-06-30
Date: Tue, 30 Jun 2026 15:59:49 +0000
Message-ID: <537075.c4845497137@nixpkgs.nixlore.dev>
In-Reply-To: <537075@nixpkgs.nixlore.dev>
References: <537075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537075#issuecomment-4845497137
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The infinite recursion you are having with automake is because automake uses fetchurl, which in nixpkgs uses curl by default, which in turn takes this, which then calls automake again, and we have the infinite loop. A quick look, replacing fetchurl with fetchurlBoot in automake should fix this problem, as this doesn't use curl, instead using the underlying nix builtin fetchurl. Maybe you could even just override this in the header of the file, as the fetchurl we have here is likely the boot one, something like this should work:
> 
> ```nix
> {
>   ...,
>   fetchurl,
>   ...,
>   automake,
>   automake' ? automake.override { inherit fetchurl; },
>   autoconf,
>   autoconf' ? autoconf.override { inherit fetchurl; },
> }:
> ```

`all-packages.nix` does indeed set `fetchurl = stdenv.fetchurlBoot` for libssh2, but it looks like I have to override this in a bunch of dependencies to avoid infinite loops.
