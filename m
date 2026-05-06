From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crosvm: widen common_device seccomp policy for modern kernel/glibc
Date: Wed, 06 May 2026 16:27:44 +0000
Message-ID: <517363.patch.e1b570694c26@nixpkgs.nixlore.dev>
In-Reply-To: <517363@nixpkgs.nixlore.dev>
References: <517363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517363/commits/e1b570694c269ace36a1dbe7ba73c6650075df22
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crosvm's `jail/build.rs` invokes `compile_seccomp_policy.py` at build
time and bakes the resulting `.bpf` programs into the binary (since
crosvm 107.1, fb60a5c9473b). Patching the source `.policy` files in
`postPatch` therefore flows directly into the embedded filters that
crosvm uses to jail its device proxies at runtime — no external
`--seccomp-policy-dir` is required.

Two narrow widenings, both in `common_device.policy`, are required for
any multi-process Rust device proxy to function on Linux ≥ 6.13 with
glibc ≥ 2.40:

* `prctl: arg0 == PR_SET_VMA` gains an `|| arg0 == PR_SET_NAME`
  alternation. Rust's `std::thread::Thread::new` calls
  `prctl(PR_SET_NAME, ...)` from the new thread before user code
  runs; without this, every device proxy that spawns a worker thread
  (serial, xhci, virtio-block, ...) dies with SIGSYS during
  `pthread_create`.

* `madvise: arg2 == <fixed MADV_* list>` gains an `|| arg2 == 102`
  alternation (`MADV_GUARD_INSTALL`). On kernel 6.13+, glibc 2.40+
  uses `MADV_GUARD_INSTALL` for stack guard pages, which isn't in
  the bundled list, and every Rust thread spawn dies the moment
  glibc decides to install guard pages. The constant is referenced
  numerically because `compile_seccomp_policy.py`'s constants table
  predates it.

The widenings stay conditional alternations (rather than
unconditional `madvise: 1`) so sub-policies like `jail_warden.policy`
that redefine `madvise` themselves keep working — the minijail parser
only allows redefinition while the parent rule is conditional.

### Reproduction

Without this patch, on a host with kernel ≥ 6.13 and glibc ≥ 2.40,
launching a crosvm guest produces:

```
[src/crosvm/sys/linux.rs:4312] child pid <N> killed by signal 31 (Bad system call)
```

with `audit.type=1326 syscall=28 comm="serial"` (or any other proxy)
in `journalctl -k` / `ausearch -m SECCOMP`.
---
 pkgs/by-name/cr/crosvm/package.nix | 44 ++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/pkgs/by-name/cr/crosvm/package.nix b/pkgs/by-name/cr/crosvm/package.nix
index 2a5f375c9c83..862146c52939 100644
--- a/pkgs/by-name/cr/crosvm/package.nix
+++ b/pkgs/by-name/cr/crosvm/package.nix
@@ -63,6 +63,50 @@ rustPlatform.buildRustPackage {
 
   buildFeatures = [ "virgl_renderer" ];
 
+  # Patch the bundled `.policy` source files in `jail/seccomp/<arch>/`
+  # *before* crosvm's own build runs. crosvm's `jail/build.rs` invokes
+  # `third_party/minijail/tools/compile_seccomp_policy.py` at compile
+  # time and bakes the resulting `.bpf` programs into the binary
+  # (since crosvm 107.1, fb60a5c9473b), so editing the source policies
+  # at this point flows directly into the embedded filters that
+  # crosvm jails its device proxies with at runtime.
+  #
+  # Two narrow widenings are required for any multi-process Rust device
+  # proxy to function on Linux ≥ 6.13 with glibc ≥ 2.40, both in
+  # `common_device.policy`:
+  #
+  #   - `prctl: arg0 == PR_SET_VMA` gains an `|| arg0 == PR_SET_NAME`
+  #     alternation. Rust's `std::thread::Thread::new` calls
+  #     `prctl(PR_SET_NAME, ...)` from the new thread before user code
+  #     runs; without this, every device proxy that spawns a worker
+  #     thread (serial, xhci, virtio-block, ...) dies with SIGSYS
+  #     during `pthread_create`.
+  #
+  #   - `madvise: arg2 == <fixed MADV_* list>` gains an
+  #     `|| arg2 == 102` alternation (`MADV_GUARD_INSTALL`). On kernel
+  #     6.13+, glibc 2.40+ uses `MADV_GUARD_INSTALL` for stack guard
+  #     pages, which isn't in the bundled list, and every Rust thread
+  #     spawn dies the moment glibc decides to install guard pages.
+  #     The constant is referenced numerically because
+  #     `compile_seccomp_policy.py`'s constants table predates it.
+  #     Keeping the rule a conditional alternation (rather than
+  #     collapsing to `madvise: 1`) preserves the bundled `@include`
+  #     contract — sub-policies like `jail_warden.policy` redefine
+  #     `madvise` themselves, which the minijail parser only allows
+  #     while the parent rule is conditional.
+  postPatch = ''
+    if [ ! -f jail/seccomp/x86_64/common_device.policy ]; then
+      echo "no common_device.policy found under jail/seccomp/x86_64/" >&2
+      exit 1
+    fi
+    for policy in jail/seccomp/*/common_device.policy; do
+      sed -i \
+        -e 's~^prctl: arg0 == PR_SET_VMA$~prctl: arg0 == PR_SET_VMA || arg0 == PR_SET_NAME~' \
+        -e 's~^\(madvise: arg2 ==.*\)$~\1 || arg2 == 102~' \
+        "$policy"
+    done
+  '';
+
   passthru = {
     updateScript = writeShellScript "update-crosvm.sh" ''
       set -ue
