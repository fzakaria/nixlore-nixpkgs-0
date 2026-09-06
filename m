From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mojo: init at unstable-2026-08-21
Date: Sun, 06 Sep 2026 20:07:48 +0000
Message-ID: <557600.c5561842011@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600#issuecomment-5561842011
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It cannot, at least not from the public Modular tree. The MAX C++ runtime (MLRT / DeviceContext) is not published, and the public Bazel API forces accelerator support off. On the compiler this PR produces, --print-supported-accelerators is empty, --target-accelerator nvidia:sm_75 --emit asm does not emit PTX, and from max.gpu.host import DeviceContext fails.

Ah, that's a bummer esp considering the press around the open source release. I was not aware of this.

> So I think https://github.com/NixOS/nixpkgs/pull/559250 is the better first pkgs.mojo: it is the 1.0.0 release, covers both Linux architectures, and actually ships CUDA/MAX. I am fine with this PR not taking the mojo attribute. Happy to leave it open as a free CPU-only compiler if that is useful, or close it if reviewers would rather have a single package.

Another option would be to do a `mojo` and `mojo-bin` split. We previously did this (maybe still do?) for jaxlib and tensorflow and it worked smoothly and encouraged the source builds to eventually reach parity with the binary builds. Would you be interested in such a setup?
