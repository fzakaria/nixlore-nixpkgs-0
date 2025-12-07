From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] freebsd.pciconf: init
Date: Sun, 07 Dec 2025 05:39:11 +0000
Message-ID: <468621.patch.fdf5e52be8ff@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/fdf5e52be8ff2e0b78ea8f2b81fea4281775b629
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
new file mode 100644
index 000000000000..a2e5b03d2e22
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/pciconf.nix
@@ -0,0 +1,16 @@
+{
+  lib,
+  mkDerivation,
+}:
+mkDerivation {
+  path = "usr.sbin/pciconf";
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  meta.platorms = lib.platforms.freebsd;
+  meta.mainProgram = "pciconf";
+}
