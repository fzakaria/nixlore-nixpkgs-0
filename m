From: "Tiago Castro" <tiagolobocastro@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] p3x-onenote: refactor to use sources.json
Date: Sat, 02 May 2026 00:09:08 +0000
Message-ID: <515671.patch.8bb76da0ec7e@nixpkgs.nixlore.dev>
In-Reply-To: <515671@nixpkgs.nixlore.dev>
References: <515671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515671/commits/8bb76da0ec7e221230a54c785e76f3babfd5b5ac
X-GitHub-Login: tiagolobocastro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reads version and hashes from a sources.json.
This will facilitate upgrades via upgrade of the json file.

Signed-off-by: Tiago Castro <tiagolobocastro@gmail.com>
---
 pkgs/by-name/p3/p3x-onenote/package.nix  | 11 ++++-------
 pkgs/by-name/p3/p3x-onenote/sources.json |  7 +++++++
 2 files changed, 11 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/p3/p3x-onenote/sources.json

diff --git a/pkgs/by-name/p3/p3x-onenote/package.nix b/pkgs/by-name/p3/p3x-onenote/package.nix
index 3e4af44d2cfd..c6c4f5ea26d1 100644
--- a/pkgs/by-name/p3/p3x-onenote/package.nix
+++ b/pkgs/by-name/p3/p3x-onenote/package.nix
@@ -8,7 +8,9 @@
 
 let
   pname = "p3x-onenote";
-  version = "2025.10.111";
+  onenote = lib.importJSON ./sources.json;
+
+  version = onenote.version;
 
   plat =
     {
@@ -17,12 +19,7 @@ let
     }
     .${stdenv.hostPlatform.system};
 
-  hash =
-    {
-      aarch64-linux = "sha256-sfnRzY+1flUdIM1ey9u00j9eiDa4u5bY/f3fupV+FKM=";
-      x86_64-linux = "sha256-lgZjVVBWPloqMWX0oryNB0lxgmJCBqC7pp0AjeUMjQM=";
-    }
-    .${stdenv.hostPlatform.system};
+  hash = onenote.hash.${stdenv.hostPlatform.system};
 
   src = fetchurl {
     url = "https://github.com/patrikx3/onenote/releases/download/v${version}/P3X-OneNote-${version}${plat}.AppImage";
diff --git a/pkgs/by-name/p3/p3x-onenote/sources.json b/pkgs/by-name/p3/p3x-onenote/sources.json
new file mode 100644
index 000000000000..2283c2a35349
--- /dev/null
+++ b/pkgs/by-name/p3/p3x-onenote/sources.json
@@ -0,0 +1,7 @@
+{
+  "version": "2025.10.111",
+  "hash": {
+    "x86_64-linux": "sha256-lgZjVVBWPloqMWX0oryNB0lxgmJCBqC7pp0AjeUMjQM=",
+    "aarch64-linux": "sha256-sfnRzY+1flUdIM1ey9u00j9eiDa4u5bY/f3fupV+FKM="
+  }
+}
