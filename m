From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: cross-compilation within minimal-bootstrap
Date: Sat, 03 Oct 2026 06:26:29 +0000
Message-ID: <569681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569681
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, x86_64-linux and i686-linux packages sets with glibc and musl are bootstrapped from minimal hex0 seeds (< 1kB each). Support in the early stages of the bootstrap process place restrictions on which further platforms can be bootstrapped; currently only riscv64-linux would be within reach, and aarch64-linux is not.

To solve this issue, work has been done to implement proper cross-compilation within minimal-bootstrap (#494106). The idea is that x86_64-linux builders could be used to produce bootstrap binaries for other platforms automatically and reproducibly, without relying on bootstrap binary tarballs. This also gives the same level of trusting-trust-attack protection to other platforms.

A cross-compilation setup also has the nice side-effect that the even currently-bootstrapped platforms can be made more robust: the gcc build system behaves in different ways depending on whether the target platform is musl or glibc. Currently we lie and say it is glibc unconditionally, but this is... not ideal. Trying to isolate a solution within the gcc build system made problems pop up elsewhere (libc's, dynamic linking, binutils prefixes), requiring further workarounds of their own.

I am opening this issue to document the blockers/intermediate steps to making the setup robust enough for final integration into nixpkgs.

**Subtasks**
- [ ] Prepare glibc for cross compilation (missed during #507836) (see #594495)
- [ ] Unconditionally prefix binutils and gcc executables wherever possible
- [ ] Patch musl and gcc for __stack_chk_fail_local on i686-unknown-linux-musl
- [ ] Build libgcc in two stages: without libc to produce static libgcc, then with libc to produce shared libgcc_s
- [ ] Fix hardcoded `ARCH=x86` in linux-headers (see #594495)
- [ ] Refactor `pkgs/os-specific/linux/minimal-bootstrap/default.nix` to separate build and host packages
- [ ] Stop using fake `-gnu` platform strings where possible
- [ ] Take build and host platforms as parameters from stdenv
- [ ] Enable as bootstrap path for individually tested stdenv platforms
- [x] #532618
- [x] #532616
- [x] #507836

Many of the above tasks may be dependent on each other, even circularly. The gcc build system can prove brittle until the `-gnu` platform string issue is fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/569681
