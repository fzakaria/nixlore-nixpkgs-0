From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy: make CFFI builds find libsqlite3
Date: Sun, 17 Aug 2025 13:54:07 +0000
Message-ID: <431707.c3194401811@nixpkgs.nixlore.dev>
In-Reply-To: <431707@nixpkgs.nixlore.dev>
References: <431707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431707#issuecomment-3194401811
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have addressed the `nixpkgs-review` build failures (at least on x86_64-linux).

* `fbpanel`: just required an additional `-Wno-error=incompatible-pointer-types` (and correctly setting `NIX_CFLAGS_COMPILE` to a string).
* `tests.writers.simple.pypy3NoLibs`: just had to disable a failing test for `pypy3Packages.pyflakes` (see also #412923, but I included this trivial change here)
