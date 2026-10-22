From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-{mes,musl*}: Fix broken fetches
Date: Thu, 22 Oct 2026 16:02:52 +0000
Message-ID: <576526.c6345293400@nixpkgs.nixlore.dev>
In-Reply-To: <576526@nixpkgs.nixlore.dev>
References: <576526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576526#issuecomment-6345293400
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this may well be an existing issue though and not a regression, as i've seen symptoms similar to this (inodes leaking through the build sandbox with values too large for 32-bit glibc to handle -- maybe that's what the "changed dev/ino" is signaling) in pkgsi686Linux packages downstream of the bootstrap before.

Right, I tried invoking a fresh rebuild of coreutils-musl a few times, and I did not encounter this issue. Since bash 2.05b is mentioned in the error messages, I have a suspicion this could be a mes-libc bug. Indeed, there `ino_t` is [defined as 32-bit for i686](https://gitlab.com/janneke/mes/-/blob/master/include/sys/types.h?ref_type=heads#L70).
