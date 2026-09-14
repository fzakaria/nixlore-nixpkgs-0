From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schroedinger: fix riscv64-linux build
Date: Mon, 14 Sep 2026 08:18:36 +0000
Message-ID: <563130.patch.e7b58acb8f3a@nixpkgs.nixlore.dev>
In-Reply-To: <563130@nixpkgs.nixlore.dev>
References: <563130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563130/commits/e7b58acb8f3a10bbc1a02ea480b703e870a99923
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schroedinger/package.nix            |  3 +++
 .../sc/schroedinger/riscv64-orc-backup.patch        | 13 +++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/by-name/sc/schroedinger/riscv64-orc-backup.patch

diff --git a/pkgs/by-name/sc/schroedinger/package.nix b/pkgs/by-name/sc/schroedinger/package.nix
index 69909bf83141..ba0911a95f46 100644
--- a/pkgs/by-name/sc/schroedinger/package.nix
+++ b/pkgs/by-name/sc/schroedinger/package.nix
@@ -35,6 +35,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   patchFlags = [ "-p0" ];
   patches = [
+    # force orc C backup code on RISC-V: the RVV JIT miscompiles the encoder
+    ./riscv64-orc-backup.patch
+
     (fetchpatch {
       url = "https://raw.githubusercontent.com/macports/macports-ports/master/multimedia/schroedinger/files/patch-testsuite-Makefile.am.diff";
       sha256 = "0cc8ymvgjgwy7ghca2dd8m8pxpinf27s2i8krf2m3fzv2ckq09v3";
diff --git a/pkgs/by-name/sc/schroedinger/riscv64-orc-backup.patch b/pkgs/by-name/sc/schroedinger/riscv64-orc-backup.patch
new file mode 100644
index 000000000000..8aec532c8e86
--- /dev/null
+++ b/pkgs/by-name/sc/schroedinger/riscv64-orc-backup.patch
@@ -0,0 +1,13 @@
+--- schroedinger/schro.c
++++ schroedinger/schro.c
+@@ -31,6 +31,10 @@
+ 
+   inited = TRUE;
+ 
++#if defined(__riscv)
++  setenv ("ORC_CODE", "backup,emulate", 0);
++#endif
++
+   orc_init ();
+   schro_orc_init ();
+ 
