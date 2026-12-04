From: "woeter69" <woeter69@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tinycc: libtcc.pc contains unsubstituted output placeholders
Date: Fri, 04 Dec 2026 11:04:23 +0000
Message-ID: <595326.c7409596116@nixpkgs.nixlore.dev>
In-Reply-To: <595326@nixpkgs.nixlore.dev>
References: <595326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595326#issuecomment-7409596116
X-GitHub-Login: woeter69
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I reproduced this issue on `2531bcf87`, and the main issue seems to be `makePkgconfigItem` only converts `out` placeholder and leaves `dev` and `lib` placeholders unresolved, I have a local fix based on Boost's existing pkg-config implementation which passes both TinyCC's existing tests and custom `libtcc` tests, are you or anyone else working on this?
