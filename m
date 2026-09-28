From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: use macros from autoconf-archive for gcc 16
Date: Mon, 28 Sep 2026 22:05:31 +0000
Message-ID: <568002.c5879593288@nixpkgs.nixlore.dev>
In-Reply-To: <568002@nixpkgs.nixlore.dev>
References: <568002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568002#issuecomment-5879593288
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about bumping `AX_CXX_COMPILE_STDCXX` in `configure.ac`?

fine with me, if you'd prefer that (though we should probably pass it as `./configure CXXFLAGS=-std=c++20` on a technical level, as that's the intended user-facing way to override it with autoconf afaik). however, the released version of mosh does not build with C++20 on macos; we'd need to backport https://github.com/mobile-shell/mosh/commit/ee757a2210508bbf7efccca421af184ed320c10e. if you rather we do that, i can switch this.
