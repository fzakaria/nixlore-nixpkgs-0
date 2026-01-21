From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: make withAWS depend only on platform's aws-c-common availability
Date: Wed, 21 Jan 2026 00:30:10 +0000
Message-ID: <481994.c3775574493@nixpkgs.nixlore.dev>
In-Reply-To: <481994@nixpkgs.nixlore.dev>
References: <481994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481994#issuecomment-3775574493
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried afew combinations of `nix` / `nixStatic` / `nixVersions.nix_2_28` and `pkgsStatic` / `pkgsCross.aarch64-multiplatform` / `pkgsCross.aarch64-multiplatform-musl`, and the only one that seems borked in my testing is `pkgsCross.aarch64-multiplatform-musl.nix` (after pulling in the fix for musl `which` from staging). But the failure is in `libexpr` and thus not a result of this PR.

```
FAILED: [code=1] libnixexpr.so 
aarch64-unknown-linux-musl-g++  -o libnixexpr.so libnixexpr.so.p/meson-generated_.._parser-tab.cc.o libnixexpr.so.p/meson-generated_.._lexer-tab.cc.o libnixexpr.so.p/attr-path.cc.o libnixexpr.so.p/attr-set.cc.o libnixexpr.so.p/eval-cache.cc.o libnixexpr.so.p/eval-error.cc.>
/nix/store/31fr4z3y0b5zsqagvxkwnvc7zqzjw3n7-fortify-headers-1.1alpine3/include/stdio.h: In function '__to_xstring.constprop':
/nix/store/31fr4z3y0b5zsqagvxkwnvc7zqzjw3n7-fortify-headers-1.1alpine3/include/stdio.h:80:28: error: inlining failed in call to 'always_inline' 'vsnprintf': function body can be overwritten at link time
   80 | _FORTIFY_FN(vsnprintf) int vsnprintf(char * _FORTIFY_POS0 __s, size_t __n,
      |                            ^
```
