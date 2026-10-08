From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: keep enough to rebuild images from `vmlinux`
Date: Thu, 08 Oct 2026 16:18:45 +0000
Message-ID: <571170.c6064226274@nixpkgs.nixlore.dev>
In-Reply-To: <571170@nixpkgs.nixlore.dev>
References: <571170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571170#issuecomment-6064226274
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `linux` on `x86_64-linux`, the `dev` output goes from 623 MiB before this whole PR stack to 656 MiB after it, dominated by the 384–392 MiB unstripped `vmlinux` we include (and the actual delta is more like 25 MiB when taking into account the 8 MiB growth of `vmlinux` from the other changes in the stack).

The tricks we do to strip down the kernel source and build trees predate including the `vmlinux` and are probably not very high value right now; it’s just a very big output. I could narrow down the exact set of files preserved for image rebuilds to save some of the delta, but it would make it more brittle and noisy in the derivation code, so it didn’t feel worth it for a ~4% difference, especially as compression will likely reduce the gap further.

(We shouldn’t have to include the whole `vmlinux`, especially now that debugging tools are increasingly using the in‐kernel‐image BTF information rather than relying on a sidecar ELF, but the kernel tooling isn’t really set up to build BTF information for out‐of‐tree modules without doing so; it’d take a bit of custom fiddling to get that working without, and theoretically there are some obscure use cases that could suffer very mildly for the lack of the `vmlinux`. That’s out of scope for this stack, in any case, and image rebuilds are another use case for `vmlinux` while we have it around anyway; it would be non‐trivial additional work to stitch an image back together from the raw format it gets converted into for many non‐`bzImage` formats.)
