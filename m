From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/31] freebsd.kbdmap: init
Date: Sun, 07 Dec 2025 05:38:53 +0000
Message-ID: <468621.patch.17562edc731c@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/17562edc731c02a42f1da1172fac224f1a90d8a0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix | 21 ++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix b/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix
new file mode 100644
index 000000000000..9f3b3b0742bf
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/kbdmap.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  mkDerivation,
+  libbsddialog,
+}:
+mkDerivation {
+  path = "usr.sbin/kbdmap";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  buildInputs = [
+    libbsddialog
+  ];
+
+  meta.mainProgram = "kbdmap";
+  meta.platforms = lib.platforms.freebsd;
+}
