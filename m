From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Thu, 24 Sep 2026 18:31:42 +0000
Message-ID: <554125.c5819890037@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5819890037
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't the kernel and driver in stable be pinned to a pair that
> work/compile together? Otherwise stable isn't.
> […](#)

Sadly kernel updates pretty much need to be backported since linux does not do security patches for every kernel release. But since updating the kernel doesn't do anything until you restart this is mostly safe.

The thing that breaks the nvidia driver is usually the `linux_latest` branch since it actually introduces changes that require driver updates. Other versions of the linux kernel usually aren't affected by this problem until the end of the release cycle.

TLDR: kernel releases definitely can't be pinned, and broken out-of-tree kernel modules aren't blocking.
