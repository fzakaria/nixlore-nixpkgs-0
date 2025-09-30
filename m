From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tuxedo-drivers-6.16.9-4.12.2
Date: Tue, 30 Sep 2025 17:02:47 +0000
Message-ID: <447483.c3353069146@nixpkgs.nixlore.dev>
In-Reply-To: <447483@nixpkgs.nixlore.dev>
References: <447483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447483#issuecomment-3353069146
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes a backport would fix this, we would have to backport quite a few version bumps to catch up with unstable.

The error that you get when building on unstable is from `pkgs/build-support/kernel/modules-closure.sh`. But funny enough, the path that you get for the kernel modules is different from the one I get locally when building on the unstable branch, I get `/nix/store/dz8jc3dm1iwj9r1s0ksm55kdqys0pafn-linux-6.16.9-modules` which also does contain the `nvme` module
