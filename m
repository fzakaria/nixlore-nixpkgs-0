From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/31] freebsd.tip: init
Date: Sun, 07 Dec 2025 05:39:18 +0000
Message-ID: <468621.patch.9145da72f565@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/9145da72f5653e19afef2971e4455f562f6bb1bf
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/tip.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/tip.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix b/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix
new file mode 100644
index 000000000000..0cc1b74b9d83
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/tip.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.bin/tip";
+  extraPaths = [
+    "usr.bin/Makefile.inc"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+  meta.mainProgram = "tip";
+}
