From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/31] freebsd.growfs: init
Date: Sun, 07 Dec 2025 05:39:17 +0000
Message-ID: <468621.patch.0a50d780acd0@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/0a50d780acd071af9dd56ed0883ae6de090378b6
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix | 28 ++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix b/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix
new file mode 100644
index 000000000000..02f8988342c1
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/growfs.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  mkDerivation,
+  libufs,
+  libutil,
+}:
+mkDerivation {
+  path = "sbin/growfs";
+  extraPaths = [
+    "sbin/mount"
+  ];
+
+  buildInputs = [
+    libufs
+    libutil
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  MK_TESTS = "no";
+
+  meta.mainProgram = "growfs";
+  meta.platforms = lib.platforms.freebsd;
+}
