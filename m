From: "PrismKitty" <PrismKitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] orca-slicer: drop gcc-unwrapped
Date: Fri, 16 Oct 2026 19:58:25 +0000
Message-ID: <574908.c6223592749@nixpkgs.nixlore.dev>
In-Reply-To: <574908@nixpkgs.nixlore.dev>
References: <574908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574908#issuecomment-6223592749
X-GitHub-Login: PrismKitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor I've reproduced it on stock nixos-26.05.

2.3.2 doesn't crash at startup, but with the Bambu network plugin installed (02.03.00.62) it aborts when you send a job to the printer:

```
$ nix build github:NixOS/nixpkgs/26f4107e47e3ad0ffd0db220469ba83b6f6d96e8#orca-slicer
$ ./result/bin/orca-slicer
free(): invalid size
abort (core dumped)  ./result/bin/orca-slicer
```

The backtrace matches the one in #557126:

```
#0-#5  libc.so.6                    (malloc_printerr -> abort)
#6     std::locale::_Impl::~_Impl   (.orca-slicer-wrapped)
#7     libstdc++.so.6.0.34
```

So the backport is needed. 2.4.x reaches the bug at startup, and 2.3.2 reaches it on send.

@zraexy thanks for pushing the fix through!
