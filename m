From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: build with --enable-default-pie configure option
Date: Sat, 13 Sep 2025 16:29:53 +0000
Message-ID: <439314.c3288603104@nixpkgs.nixlore.dev>
In-Reply-To: <439314@nixpkgs.nixlore.dev>
References: <439314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439314#issuecomment-3288603104
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Lifting some discussion points from matrix staging channel)

> Do you know why pkgsStatic.hello produces a working binary on aarch64 linux with this PR, but enabling the hardening flag produces a broken binary?

I think that's because `-fPIE` + `-static` still gets you a static executable rather than a relocatable binary.

If we want `--enable-default-pie` + `-static` to implicitly mean `-static-pie` it looks like we need to patch the gcc spec files. @emilazy mentioned alpine have something in the thread above and I found https://gitlab.alpinelinux.org/alpine/aports/-/blob/3.15-stable/main/gcc9/0012-static-pie.patch as an example.

I don't think we need to block changing the default here on working out a nice way to enable `static-pie` by default.
