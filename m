From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libarchive: 3.8.4 -> 3.8.6
Date: Tue, 07 Apr 2026 19:47:39 +0000
Message-ID: <477164.c4201774900@nixpkgs.nixlore.dev>
In-Reply-To: <477164@nixpkgs.nixlore.dev>
References: <477164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477164#issuecomment-4201774900
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. This is wonky. I don't have a Darwin machine, so I can't experiment, but I have noticed:

This is in the failing logs at https://hydra.nixos.org/build/325956188 (v3.8.6):
```
checking for iconv... yes
checking for working iconv... no
checking whether iconv is compatible with its POSIX signature... yes
checking for iconv.h... yes
```

From https://hydra.nixos.org/build/323408254, a previous successful run on staging-next (v3.8.4):
```
checking for iconv... yes
checking for working iconv... yes
checking how to link with libiconv... -liconv
checking for iconv declaration... 
         extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking for iconv.h... yes
checking for localcharset.h... yes
checking for iconv... no
```

From https://hydra.nixos.org/build/324832915, a successful run on staging-next-25.11 (v3.8.6, the same version as this):
```
checking for iconv... yes
checking for working iconv... yes
checking how to link with libiconv... -liconv
checking for iconv declaration... 
         extern size_t iconv (iconv_t cd, char * *inbuf, size_t *inbytesleft, char * *outbuf, size_t *outbytesleft);
checking for iconv.h... yes
checking for localcharset.h... yes
checking for iconv... no
```

I can't seem to find a clear cause for this. ~~https://github.com/libarchive/libarchive/commit/3ff73fdfce4814a886024658acf4a358bc55eca6 is the only potentially relevant code change I could find between v3.8.4 and v3.8.6, and even that doesn't seem like it could cause this.~~ (nevermind, we don't use cmake at all) Either way, it seems unlikely that it's *purely* a libarchive code change, since the exact same version (v3.8.6) still has successful builds on 25.11, and the only differences in package.nix are in `meta.pkgConfigModules`, `passthru.tests.pkg-config`, and cygwin conditionals.

I suspect (though can't test) that the fix is simple as adding `++ lib.optional stdenv.hostPlatform.isDarwin libiconv` to `buildInputs`, but it's slightly weird that there's no clear cause. It might be the intersection of this and another change, or entirely unrelated to this update at all.
