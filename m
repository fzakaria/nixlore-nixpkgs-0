From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] aws-lc-fips-{validated,recommended}: init at 2.0.0 / 3.3.0
Date: Fri, 30 Oct 2026 07:04:27 +0000
Message-ID: <514445.rc4421233430@nixpkgs.nixlore.dev>
In-Reply-To: <514445.patch.cdf7fd95b697@nixpkgs.nixlore.dev>
References: <514445@nixpkgs.nixlore.dev> <514445.patch.cdf7fd95b697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514445#discussion_r4421233430
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc-fips-validated/package.nix b/pkgs/by-name/aw/aws-lc-fips-validated/package.nix

Fails to build on latest staging
```

In file included from /build/aws-lc-AWS-LC-FIPS-2.0.0/crypto/fipsmodule/bcm.c:41:
/build/aws-lc-AWS-LC-FIPS-2.0.0/crypto/fipsmodule/../internal.h:803:10: error: returning 'const void *' from a function with result type 'void *' discards qualifiers [-Werror,-Wincompatible-pointer-types-discards-qualifiers]
  803 |   return memchr(s, c, n);
      |          ^~~~~~~~~~~~~~~
/nix/store/09p6jdswfsqzjndk5v03zlk3d59zfs4c-glibc-2.44-57-dev/include/string.h:122:3: note: expanded from macro 'memchr'
  122 |   __glibc_const_generic (S, const void *, memchr (S, C, N))
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/09p6jdswfsqzjndk5v03zlk3d59zfs4c-glibc-2.44-57-dev/include/sys/cdefs.h:838:3: note: expanded from macro '__glibc_const_generic'
  838 |   _Generic (0 ? (PTR) : (void *) 1,                     \
      |   ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  839 |             const void *: (CTYPE) (CALL),               \
      |             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  840 |             default: CALL)
      |             ~~~~~~~~~~~~~~
```
