From: "louzt" <louzt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11
Date: Wed, 17 Jun 2026 09:44:01 +0000
Message-ID: <510962.c4728311769@nixpkgs.nixlore.dev>
In-Reply-To: <510962@nixpkgs.nixlore.dev>
References: <510962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510962#issuecomment-4728311769
X-GitHub-Login: louzt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone landing here from Google trying to build `nvidia-x11` on kernel 7.0+ and hitting the `VMA_LOCK_OFFSET` / `__is_vma_write_locked` DKMS failure:

This is an upstream kernel API breakage in Linux 7.0 — `VMA_LOCK_OFFSET` was removed from `include/linux/mm_types.h` and the `__is_vma_write_locked()` signature changed from 2 args to 1.

If you're overriding the package or maintaining a custom derivation, I wrote a forward-compatibility patch for the NVIDIA source tree that bridges the API gap. It adds `#if LINUX_VERSION_CODE >= KERNEL_VERSION(7, 0, 0)` conditionals to `nv-mmap.c` so DKMS can compile:

**https://gist.github.com/louzt/1c85044d5090d19223c3f5edf426a19e**

I'm not a NixOS user so I couldn't test the nix build directly, but the C logic is the same across distros. If someone wants to turn this into a Nix patch, it should apply cleanly to the `nv-mmap.c` in the nvidia-x11 package source.
