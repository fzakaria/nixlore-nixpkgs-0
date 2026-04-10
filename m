From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: antigravity-fhs: crash/coredump on exit
Date: Fri, 10 Apr 2026 20:26:13 +0000
Message-ID: <508746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508746
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When closing the fhs-wrapped version of antigravity, the application consistently crashes with a SIGILL/SIGTRAP (`ud2`) and generates a coredump. While this doesn't impact functionality (as it happens during termination), it heavily spams systemd-coredump logs on every editor shutdown.

I analyzed the coredump with a debugger:
```
► 0 0x562a03f70e23 (ud2)
 ...
 1a:00d0│     0x7ffd23468420 —▸ 0x7f4db06f3380 (dirTreeCache()::cache) —▸ 0x3de401fcdc00 ◂— 0xefefefefefefefef
 ...
 1f:00f8│     0x7ffd23468448 —▸ 0x7f4db06b81df (std::_Hashtable<...>::_M_rehash(...)+175)
 21:0108│     0x7ffd23468458 —▸ 0x7f4db06f1298 (vtable for std::_Sp_counted_deleter<DirTree*, DirTreeDeleter, ...>+16)
 25:0128│     0x7ffd23468478 —▸ 0x7f4db06b8a1c (std::_Sp_counted_deleter<DirTree*, DirTreeDeleter, ...>::_M_dispose()+812)
```
1) Bundled `@parcel/watcher` (native Node addon) maintains a static cache map `dirTreeCache()::cache`
2) On exit, `__cxa_atexit` destroys the static map. Electron's memory allocator (`PartitionAlloc`) frees the memory and poisons the heap with `0xefefefefefefefef` to catch dangling pointers.
3) `std::shared_ptr<DirTree>` drops its reference count to zero. `DirTreeDeleter` fires and attempts to remove the tree from the destroyed static cache map. It dereferences the poisoned `0xefefefef...` pointer, and security assertions force a `ud2` trap.

So something is broken in `@parcel/watcher`.
I am not sure if this issue is related to the Nix wrapping, or if it is a general bug in antigravity.

### Steps to reproduce

1) Open some project in antigravity
2) Close antigravity
3) Check `coredumpctl list` for new entries

### Expected behaviour

The application should terminate cleanly without crashing or generating a coredump upon exit

### Screenshots

_No response_

### Relevant log output
(typical `coredumpctl info`)
```console
           PID: 20457 (antigravity)
           UID: 1000 (user)
           GID: 1000 (user)
        Signal: 5 (TRAP)
     Timestamp: Fri 2026-04-10 22:46:33 (9min ago)
  Command Line: /proc/self/exe --type=utility --utility-sub-type=node.mojom.NodeService --lang=en-US --service-sandbox-type=none --ren>
    Executable: /nix/store/i1wk67xzc1yd4q9z13br8jfgn9csxm4d-antigravity-1.22.2/lib/antigravity/antigravity
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.chromium.Chromium-19268.scope
          Unit: user@1000.service
     User Unit: app-org.chromium.Chromium-19268.scope
         Slice: user-1000.slice
     Owner UID: 1000 (user)
       Boot ID: a24e3f633ffc4481b01991b607f287e2
    Machine ID: 6c486aa9e9d94717af07e362481d60e6
      Hostname: kickshaw
       Storage: /var/lib/systemd/coredump/core.antigravity.1000.a24e3f633ffc4481b01991b607f287e2.20457.1775850393000000.zst (truncated)
  Size on Disk: 6.7M
       Message: Process 20457 (antigravity) of user 1000 dumped core.
                
                Stack trace of thread 20457:
                #0  0x000055bb1d66be23 n/a (n/a + 0x0)
                ELF object binary architecture: AMD x86-64
```
### Additional context

_No response_

### System metadata
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21-xanmod1, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/hdb0cdayc6nkzm1m796hsb9kpsnkmmm0-nixpkgs-unstable-kickshaw`
```
### Notify maintainers

@xiaoxiangmoe @Zaczero

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/508746
