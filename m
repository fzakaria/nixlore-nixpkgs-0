From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 13:46:20 +0000
Message-ID: <444470.c3328551969@nixpkgs.nixlore.dev>
In-Reply-To: <444470@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#issuecomment-3328551969
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just finally wrapped my head around `lib.systems` a bit, and the difference between `system` and `config`...

Currently building `pkgsCross.x86_64-cygwin.hello` works, but `--argstr crossSystem x86_64-cygwin hello` doesn't, nor does `--argstr crossSystem x86_64-pc-cygwin hello`.

By using `pkgsCross` I think I avoiding dealing with the whole kernel/abi thing.  I think the only sane way to deal with this is to add cygwin as a kernel, since the usual system triple for cygwin is `x86_64-pc-cygwin`.

Q: should `isWindows` return true for cygwin?  Last time I attempted to do this I made it false.
