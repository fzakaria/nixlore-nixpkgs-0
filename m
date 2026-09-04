From: "hnkNkm" <hnkNkm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mojo: init at unstable-2026-08-21
Date: Fri, 04 Sep 2026 14:00:54 +0000
Message-ID: <557600.c5541532386@nixpkgs.nixlore.dev>
In-Reply-To: <557600@nixpkgs.nixlore.dev>
References: <557600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557600#issuecomment-5541532386
X-GitHub-Login: hnkNkm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela I looked into the question you raised on #559250 — whether GPU/MAX could be added to this source build.

It cannot, at least not from the public Modular tree. The MAX C++ runtime (`MLRT` / `DeviceContext`) is not published, and the public Bazel API forces accelerator support off. On the compiler this PR produces, `--print-supported-accelerators` is empty, `--target-accelerator nvidia:sm_75 --emit asm` does not emit PTX, and `from max.gpu.host import DeviceContext` fails.

So I think #559250 is the better first `pkgs.mojo`: it is the 1.0.0 release, covers both Linux architectures, and actually ships CUDA/MAX. I am fine with this PR not taking the `mojo` attribute. Happy to leave it open as a free CPU-only compiler if that is useful, or close it if reviewers would rather have a single package.
