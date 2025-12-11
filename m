From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler: Apply patches to fix PPC64 ELFv2 support
Date: Thu, 11 Dec 2025 10:51:01 +0000
Message-ID: <462247.rc2610113657@nixpkgs.nixlore.dev>
In-Reply-To: <462247@nixpkgs.nixlore.dev>
References: <462247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462247#discussion_r2610113657
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/ghc-9.4-PPC-Support-ELF-v2-on-powerpc64-big-endian.patch b/pkgs/development/compilers/ghc/ghc-9.4-PPC-Support-ELF-v2-on-powerpc64-big-endian.patch
> @@ -0,0 +1,216 @@
> [...]
> ++                         GCP64ELF 1 -> stackOffset' + 4
> ++                         -- ELF v2 ABI Revision 1.5 Section 2.2.3.3. requires
> ++                         -- a single-precision floating-point value
> ++                         -- to be mapped to the least-significant
> ++                         -- word in a single doubleword.
> ++                         GCP64ELF 2 -> case platformByteOrder platform of
> ++                                       BigEndian    -> stackOffset' + 4
> ++                                       LittleEndian -> stackOffset'

Isn't this missing the `_               -> stackOffset'` line?

This seems to be still preserved in the fetched patch, why not here?
