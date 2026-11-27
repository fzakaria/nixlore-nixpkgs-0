From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/xpra: fix setupPyBuildFlags being ignored with pyproject = true
Date: Fri, 27 Nov 2026 23:27:36 +0000
Message-ID: <594383.patch.70d7829220c9@nixpkgs.nixlore.dev>
In-Reply-To: <594383@nixpkgs.nixlore.dev>
References: <594383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594383/commits/70d7829220c947ea75bb7d4ae0ef0fa104a62fd3
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/xp/xpra/package.nix | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 9a1dc0553677..8a98b89dc600 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -131,6 +131,22 @@ effectiveBuildPythonApplication (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-Wno-error=unused-function";
 
     INCLUDE_DIRS = "${pam}/include";
+
+    XPRA_EXTRA_BUILD_ARGS = lib.concatStringsSep " " (
+      [
+        "--with-Xdummy"
+        "--without-Xdummy_wrapper"
+        "--without-strict"
+        "--with-gtk3"
+        # Override these, setup.py checks for headers in /usr/* paths
+        "--with-pam"
+        "--with-vsock"
+      ]
+      ++ lib.optionals withNvenc [
+        "--with-nvenc"
+        "--with-nvjpeg_encoder"
+      ]
+    );
   };
 
   nativeBuildInputs = [
@@ -230,20 +246,6 @@ effectiveBuildPythonApplication (finalAttrs: {
       ]
     );
 
-  setupPyBuildFlags = [
-    "--with-Xdummy"
-    "--without-Xdummy_wrapper"
-    "--without-strict"
-    "--with-gtk3"
-    # Override these, setup.py checks for headers in /usr/* paths
-    "--with-pam"
-    "--with-vsock"
-  ]
-  ++ lib.optionals withNvenc [
-    "--with-nvenc"
-    "--with-nvjpeg_encoder"
-  ];
-
   dontWrapGApps = true;
 
   preFixup = ''
