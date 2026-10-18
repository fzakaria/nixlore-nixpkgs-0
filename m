From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efitools: add riscv64-linux support
Date: Sun, 18 Oct 2026 14:11:23 +0000
Message-ID: <575621.patch.780be748f7ff@nixpkgs.nixlore.dev>
In-Reply-To: <575621@nixpkgs.nixlore.dev>
References: <575621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575621/commits/780be748f7fff80923c8dacdccdbd0fe80d63543
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ef/efitools/package.nix   |  3 +++
 pkgs/by-name/ef/efitools/riscv64.patch | 12 ++++++++++++
 2 files changed, 15 insertions(+)
 create mode 100644 pkgs/by-name/ef/efitools/riscv64.patch

diff --git a/pkgs/by-name/ef/efitools/package.nix b/pkgs/by-name/ef/efitools/package.nix
index f3cc209c7d1f..350ed002072b 100644
--- a/pkgs/by-name/ef/efitools/package.nix
+++ b/pkgs/by-name/ef/efitools/package.nix
@@ -50,6 +50,9 @@ stdenv.mkDerivation (finalAttrs: {
     # https://bugs.debian.org/1122408
     ./objcopy-output-target.patch
   ]
+  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
+    ./riscv64.patch
+  ]
   ++ lib.optionals isCross [
     # Use builder's efitools to create sig lists for host
     ./cross.patch
diff --git a/pkgs/by-name/ef/efitools/riscv64.patch b/pkgs/by-name/ef/efitools/riscv64.patch
new file mode 100644
index 000000000000..c2f7e60b7e4d
--- /dev/null
+++ b/pkgs/by-name/ef/efitools/riscv64.patch
@@ -0,0 +1,12 @@
+diff --git a/Make.rules b/Make.rules
+--- a/Make.rules
++++ b/Make.rules
+@@ -8,6 +8,8 @@ else ifeq ($(ARCH),x86_64)
+ ARCH3264 =
+ else ifeq ($(ARCH),aarch64)
+ ARCH3264 =
++else ifeq ($(ARCH),riscv64)
++ARCH3264 =
+ else ifeq ($(ARCH),arm)
+ ARCH3264 =
+ else
