From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Consider enabling RANDOMIZE_KSTACK_OFFSET_DEFAULT in default kernel config
Date: Tue, 28 Apr 2026 19:18:45 +0000
Message-ID: <514514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514514
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We set `RANDOMIZE_KSTACK_OFFSET` but not `RANDOMIZE_KSTACK_OFFSET_DEFAULT`, so randomized kernel stack offsets on syscall entry are not enabled at runtime.

It's been enabled by default for a while in some other distros.

- Ubuntu: [2021](https://lists.ubuntu.com/archives/kernel-team/2021-August/123427.html)
- Debian: [2022](https://salsa.debian.org/kernel-team/linux/-/merge_requests/604)
- RHEL, Fedora: [2022](https://gitlab.com/cki-project/kernel-ark/-/commit/59826fa033c3caa9c2ba2794ba4cbead77006424), but [disabled for AArch64 RT kernels since 2024](https://gitlab.com/cki-project/kernel-ark/-/merge_requests/2933) for perf reasons.

It looks like it [introduces a significant perf regression for AArch64 syscalls](https://lists.openwall.net/linux-kernel/2025/11/18/801) due to the way it sources randomness, so we may want to make it arch specific.

@NixOS/linux-kernel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/514514
