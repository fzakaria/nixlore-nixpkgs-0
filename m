From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] f3: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:44:44 +0000
Message-ID: <600711.patch.635fbd049002@nixpkgs.nixlore.dev>
In-Reply-To: <600711@nixpkgs.nixlore.dev>
References: <600711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600711/commits/635fbd0490027b407d45decfed9ef1ee40995237
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3/package.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/f3/f3/package.nix b/pkgs/by-name/f3/f3/package.nix
index 2ce7af9cc928..1c090bea45c5 100644
--- a/pkgs/by-name/f3/f3/package.nix
+++ b/pkgs/by-name/f3/f3/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  bashNonInteractive,
   parted,
   systemdLibs,
   argp-standalone,
@@ -27,12 +28,17 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      systemdLibs
-      parted
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ argp-standalone ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildInputs = [
+    bashNonInteractive # Shebangs of f3write.h2w and log-f3wr
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    systemdLibs
+    parted
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ argp-standalone ];
 
   buildFlags = [
     "all" # f3read, f3write
