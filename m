From: "ilsubyeega" <ilsubyeega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Address /nix/store recursive lookup/syscall overhead
Date: Mon, 19 Jan 2026 12:14:25 +0000
Message-ID: <481620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481620
X-GitHub-Login: ilsubyeega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm writing this as "umbrella"/mega/tracking issue in order to address entire nixos ecosystem. the content will be modified frequently.


---

The `/nix/store` is fragmented into many sparse directories, with resources like shared libraries and plug-ins normally linked via search paths in environment variables[^1] or ELF headers[^1b]. Search paths usually consist of directories and are scanned sequentially on every look-up (e.g. every `dlopen` in case of shared objects).

[^1]: Environment variables like `XDG_DATA_DIRS`, `QT_PLUGIN_PATH`, `LD_LIBRARY_PATH`. also wrapper feed these.
[^1b]: Primarily `DT_RUNPATH`.

This results in applications making excessive filesystem calls (more than `O(n)`, normally `O(n^2)` in `n` the number of dependencies), resulting in spam of `stat`/`openat`-like syscalls ("stat storm"), 90% returning `ENOENT/EINVAL`.

This cost may be seen as trivial for high-end workstations with local file systems. "Stat storm" and sparse access pattern may, however, be significant:

- for low-power hardware (laptops, mobile, edge), causing startup delays exceeding 4 seconds even in battery balanced preset,[^2]
- with `/nix/store` deployed on network file systems (NFS, Lustre), e.g. in HPC clusters.

[^2]: Thinkpad T14 Gen1 (Intel), i5-10210U, 16+32GB, samsung nvme ssd(evo), FDE.

--- 

# Background

I ([ilsubyeega](https://github.com/ilsubyeega)) have been personally tracking this issue since KDE Plasma environment was slow[^3], and found out that it has a lot of syscalls to load each resources. I'm using a desktop right now, so i could ignore this, but soon I must use laptop while staying at univ. This didn't happen for me when using Arch which is FHS-compliant distro few years ago before switching to NixOS. Today I became aware of past discussions(2016) and started writing about this because it has not been actively discussed recent.

[^3]: https://www.reddit.com/r/kde/comments/1h7xr5n/how_can_i_speed_up_of_launching_kdeqt_based/ \
#363068

# References

- Prior research and extensive discussions include:
  - [Guix's `ld.so.cache`](https://guix.gnu.org/en/blog/2021/taming-the-stat-storm-with-a-loader-cache) also attempted in https://github.com/NixOS/nixpkgs/pull/207061
  - `pennae`'s per-DSO ld cache https://github.com/NixOS/nixpkgs/pull/207893
  - `fzakaria`'s shrinkwrap and follow-ups:
    - https://github.com/fzakaria/shrinkwrap,
    - https://github.com/fzakaria/nix-harden-needed,
    - "Mapping Out the HPC Dependency Chaos", https://arxiv.org/abs/2211,
    - "Breaking apart the Shared Object Monolith", https://github.com/NixOS/nixpkgs/files/10274134/Breaking_Apart_the_Shared_Object_Monolith.pdf.
- RFC may cover some portions about this (2025): https://github.com/NixOS/rfcs/pull/189
- Related or potentially related issues: #21345 #21676 #24844 #126590 #207061 #363068 #362353 #367683
- EDIT(SomeoneSerge): an intrinsically related problem is ld.so priorities, the "overriding of services", RPATH-vs-RUNPATH, and late-vs-early-binding, including the linking of drivers, interaction of different versions of ld.so: https://github.com/NixOS/nixpkgs/pull/59595#issuecomment-640412817, https://github.com/NixOS/nixpkgs/pull/248547, https://github.com/cachix/devenv/issues/773, https://github.com/NixOS/nixpkgs/issues/303405, https://github.com/NixOS/nixpkgs/pull/31263, https://github.com/NixOS/nixpkgs/pull/418244.

# Some scenarios

WIP. This is not a complete list of scenarios, Going to post later when i got time and will update when found new scenarios.
```bash
strace -f dolphin |& tee out
cat out | grep -F .so | wc -l
# results 4954 (loading libraries via ld and also qt's plugin)
cat out | grep -F qt.qm | wc -l
# results 7576
```

## Fontconfig overhead

Adding more fonts makes significantly more loading time. some programs like `coppwr` do not affect from this as it seems to use static font (by embedded?). The log below is running strace and line counts when installed 20 fonts in nixos system(home manager installed but its configured at nixos side).
```bash
strace -f zeditor |& tee out
cat out | grep fontconfig | grep EINVAL | wc -l
# results 318 items
cat out | grep fonts | wc -l
# results 2539 items

rm out
strace -f dolphin |& tee out
cat out | grep share/fonts | grep ENOENT | wc -l
# results 390
```

# Note

I believe there is no oneshot fix to mitigate these but it can satisfy some users which uses potato pc like me.
I use NixOS with home-manager, usually guis are installed in home-manager, just for sure.

Mention `ilsubyeega@catgirl.cloud` on matrix if needed, i might able to chat.

From my knowledge, i can propose this issue by multiple preset (not much ideal):
- energy efficient: aggressive usage of link farming for low cpu and io usage when runtime, but it trades with build time and disk inode usage.
- storage efficient: rely on some custom dynamic linker or fs cache with negative cache support.
- more security: no changes from now, there is dedicated hardening NixOS documentation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481620
