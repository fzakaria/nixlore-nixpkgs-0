From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/31] freebsd.librtld-db: init
Date: Sun, 07 Dec 2025 05:39:07 +0000
Message-ID: <468621.patch.bc73ada0a110@nixpkgs.nixlore.dev>
In-Reply-To: <468621@nixpkgs.nixlore.dev>
References: <468621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468621/commits/bc73ada0a110d220fdfb526251fb80aaa00834fb
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/freebsd/pkgs/librtld-db.nix           | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix b/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix
new file mode 100644
index 000000000000..6e8a2389d7d4
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/librtld-db.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  mkDerivation,
+  libelf,
+  libprocstat,
+}:
+mkDerivation {
+  path = "lib/librtld_db";
+  extraPaths = [
+    "lib/libproc/libproc.h"
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  buildInputs = [
+    libelf
+    libprocstat
+  ];
+
+  meta.platforms = lib.platforms.freebsd;
+}
