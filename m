From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] freebsd.netstat: init
Date: Sun, 07 Dec 2025 05:39:10 +0000
Message-ID: <468621.patch.5f60794ca91a@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/5f60794ca91ab8dffbbf1e306852f3124e82e37c
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix
new file mode 100644
index 000000000000..fbe77f936516
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/netstat.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  mkDerivation,
+  libxo,
+  libutil,
+  libmemstat,
+  libjail,
+  libnetgraph,
+}:
+mkDerivation {
+  path = "usr.bin/netstat";
+
+  buildInputs = [
+    libxo
+    libutil
+    libmemstat
+    libjail
+    libnetgraph
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+  meta.mainProgram = "netstat";
+}
