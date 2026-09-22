From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jtdx: modernize and format
Date: Tue, 22 Sep 2026 13:50:51 +0000
Message-ID: <565856.patch.044f3112a2a3@nixpkgs.nixlore.dev>
In-Reply-To: <565856@nixpkgs.nixlore.dev>
References: <565856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565856/commits/044f3112a2a35cd323441af3a4e5899ae1dccbeb
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jt/jtdx/package.nix | 44 +++++++++++++++++---------------
 1 file changed, 23 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/jt/jtdx/package.nix b/pkgs/by-name/jt/jtdx/package.nix
index d768c8247d5a..39ef2b25e957 100644
--- a/pkgs/by-name/jt/jtdx/package.nix
+++ b/pkgs/by-name/jt/jtdx/package.nix
@@ -4,24 +4,26 @@
   qt5,
   lib,
 }:
-wsjtx.overrideAttrs (old: {
-  pname = "jtdx";
-  version = "159";
-  src = fetchgit {
-    url = "https://github.com/jtdx-project/jtdx.git";
-    rev = "2a0e2bea8c66c9ca94d2ea8034cf83a68cfa40eb";
-    hash = "sha256-5KlFBlzG3hKFFGO37c+VN+FvZKSnTQXvSorB+Grns8w=";
-  };
-  buildInputs = old.buildInputs ++ [ qt5.qtwebsockets ];
-  meta = {
-    description = "wsjtx fork with some extra features";
-    maintainers = with lib.maintainers; [
-      matthewcroughan
-      sarcasticadmin
-      pkharvey
-    ];
-    homepage = "https://github.com/jtdx-project/jtdx";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-  };
-})
+wsjtx.overrideAttrs (
+  finalAttrs: old: {
+    pname = "jtdx";
+    version = "159";
+    src = fetchgit {
+      url = "https://github.com/jtdx-project/jtdx.git";
+      tag = finalAttrs.version;
+      hash = "sha256-5KlFBlzG3hKFFGO37c+VN+FvZKSnTQXvSorB+Grns8w=";
+    };
+    buildInputs = old.buildInputs ++ [ qt5.qtwebsockets ];
+    meta = {
+      description = "wsjtx fork with some extra features";
+      maintainers = with lib.maintainers; [
+        matthewcroughan
+        sarcasticadmin
+        pkharvey
+      ];
+      homepage = "https://github.com/jtdx-project/jtdx";
+      license = lib.licenses.gpl3Only;
+      platforms = lib.platforms.linux;
+    };
+  }
+)
