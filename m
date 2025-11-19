From: "simonzkl" <simonzkl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: use --cross-compile-prefix to skip strerror tests
Date: Wed, 19 Nov 2025 16:00:35 +0000
Message-ID: <451454.c3553492669@nixpkgs.nixlore.dev>
In-Reply-To: <451454@nixpkgs.nixlore.dev>
References: <451454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451454#issuecomment-3553492669
X-GitHub-Login: simonzkl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This leaves behind the following string reference in the library:

```
compiler: /nix/store/qm65c30im1v1kq3izk06y050w65rdgwk-aarch64-unknown-linux-gnu-gcc-wrapper-14.3.0/bin/aarch64-unknown-linux-gnu-gcc -fPIC -pthread -Wall -O3 -DOPENSSL_USE_NODELETE -DOPENSSL_PIC -DOPENSSL_BUILDING_OPENSSL -DNDEBUG
```

Causing `openssl` to depend on `stdenv.cc` at runtime. It also breaks cross-compilation of `libpq` as a result: https://github.com/NixOS/nixpkgs/issues/462605
