From: "14NGiestas" <14NGiestas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fortran-fpm: 0.11.0 -> 0.13.0
Date: Tue, 07 Apr 2026 06:08:43 +0000
Message-ID: <506818.c4196902165@nixpkgs.nixlore.dev>
In-Reply-To: <506818@nixpkgs.nixlore.dev>
References: <506818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506818#issuecomment-4196902165
X-GitHub-Login: 14NGiestas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still got a hash mismatch when trying to build the checkout:
>
> ```
> error: hash mismatch in fixed-output derivation '/nix/store/c4p61210fi7pm7i8i0j8qfrnk1c00cwx-fpm-0.13.0.F90.drv':
>          specified: sha256-kF2J/D1e0u/QwGSINOOQpDnxBSvbbfvTx1GHFZ0HuCQ=
>             got:    sha256-ABz/bPEUXyFbqgiIuieswGzqMKibedGovpfbP/+8jNI=
> ```
In my previous PR for 0.12.0 I correctly used sha256sum + nix hash convert (flat hash), but for this one I mistakenly used nix hash path (NAR hash) lol.

Fixed by using `nix-prefetch-url --type sha256 <url>` which gives the correct flat hash for fetchurl.
