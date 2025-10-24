From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] 64tass: rename to _64tass
Date: Fri, 24 Oct 2025 00:07:52 +0000
Message-ID: <455072.patch.c4eb0c1a5034@nixpkgs.nixlore.dev>
In-Reply-To: <455072@nixpkgs.nixlore.dev>
References: <455072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455072/commits/c4eb0c1a50349a4f55bc669d9e85bc40da091a38
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/64/64tass/package.nix  | 30 -----------------------------
 pkgs/by-name/_6/_64tass/package.nix | 30 +++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/64/64tass/package.nix
 create mode 100644 pkgs/by-name/_6/_64tass/package.nix

diff --git a/pkgs/by-name/64/64tass/package.nix b/pkgs/by-name/64/64tass/package.nix
deleted file mode 100644
index 9179e41cfa65..000000000000
--- a/pkgs/by-name/64/64tass/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "64tass";
-  version = "1.60.3243";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/tass64/64tass-${finalAttrs.version}-src.zip";
-    hash = "sha256-73/MoQqqM966xtN4D8F85HZSw/gEpcFQ2JiH3k6vI+4=";
-  };
-
-  installFlags = [ "prefix=$(out)" ];
-
-  meta = {
-    homepage = "https://tass64.sourceforge.net/";
-    description = "Multi pass optimizing macro assembler for the 65xx series of processors";
-    license = [
-      lib.licenses.gpl2Plus
-      lib.licenses.lgpl2Only
-      lib.licenses.lgpl21Only
-      lib.licenses.mit
-    ];
-    maintainers = [ lib.maintainers.matthewcroughan ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/_6/_64tass/package.nix b/pkgs/by-name/_6/_64tass/package.nix
new file mode 100644
index 000000000000..9179e41cfa65
--- /dev/null
+++ b/pkgs/by-name/_6/_64tass/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "64tass";
+  version = "1.60.3243";
+
+  src = fetchzip {
+    url = "mirror://sourceforge/tass64/64tass-${finalAttrs.version}-src.zip";
+    hash = "sha256-73/MoQqqM966xtN4D8F85HZSw/gEpcFQ2JiH3k6vI+4=";
+  };
+
+  installFlags = [ "prefix=$(out)" ];
+
+  meta = {
+    homepage = "https://tass64.sourceforge.net/";
+    description = "Multi pass optimizing macro assembler for the 65xx series of processors";
+    license = [
+      lib.licenses.gpl2Plus
+      lib.licenses.lgpl2Only
+      lib.licenses.lgpl21Only
+      lib.licenses.mit
+    ];
+    maintainers = [ lib.maintainers.matthewcroughan ];
+    platforms = lib.platforms.linux;
+  };
+})
