From: "shikanime" <shikanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/amd-npu: init
Date: Sat, 24 Oct 2026 21:20:57 +0000
Message-ID: <578489.c6389683095@nixpkgs.nixlore.dev>
In-Reply-To: <578489@nixpkgs.nixlore.dev>
References: <578489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578489#issuecomment-6389683095
X-GitHub-Login: shikanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Build verification** (x86_64, 32-core remote builder, 653 GB free):

- `pkgs.xrt.xdna` builds clean: `/nix/store/4xarw8qyl328hg18qwp2597k6ny0cc3a-xrt-amdxdna-2.21.75`, zero errors, ships `libxrt_core.so.2` / `libxrt_coreutil.so.2` / `libxrt_driver_xdna.so.2` in `lib/` (the symlinkJoin layout XRT expects — plugin found next to coreutil).
- Full NixOS toplevel with `hardware.cpu.amd.npu.enable = true` against this tree builds and realises: `/nix/store/5h1k32vrmj18905sjvbsnzv67dx6d6f9-nixos-system-nixos-26.11pre-git`; the built system's `sw/bin` carries `xrt-smi`/`xbmgmt`, `etc/udev/rules.d/99-local.rules` carries the `KERNEL=="accel*"` rule, and `etc/modules-load.d` lists `amdxdna`.
- The kernel-6.14 assertion verified both ways by full eval: `linuxPackages_6_6` aborts with `hardware.cpu.amd.npu requires kernel 6.14 or later for the in-tree amdxdna driver.`; default kernel passes.
