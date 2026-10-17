From: "Evgeny Kurnevsky" <kurnevsky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mkKdeDerivation: add extraOutputs arg
Date: Sat, 17 Oct 2026 15:25:33 +0000
Message-ID: <575303.patch.1b598c94b948@nixpkgs.nixlore.dev>
In-Reply-To: <575303@nixpkgs.nixlore.dev>
References: <575303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575303/commits/1b598c94b94826f32494ff2fadbacb8365f641eb
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/lib/mk-kde-derivation.nix           | 5 ++++-
 pkgs/kde/plasma/plasma-workspace/default.nix | 7 +------
 2 files changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/kde/lib/mk-kde-derivation.nix b/pkgs/kde/lib/mk-kde-derivation.nix
index 20ccc149995d..d5936c4839be 100644
--- a/pkgs/kde/lib/mk-kde-derivation.nix
+++ b/pkgs/kde/lib/mk-kde-derivation.nix
@@ -67,6 +67,7 @@ in
   extraNativeBuildInputs ? [ ],
   extraPropagatedBuildInputs ? [ ],
   extraCmakeFlags ? [ ],
+  extraOutputs ? [ ],
   excludeDependencies ? [ ],
   hasPythonBindings ? false,
   ...
@@ -106,7 +107,8 @@ let
       "dev"
       "devtools"
     ]
-    ++ lib.optionals hasPythonBindings [ "python" ];
+    ++ lib.optionals hasPythonBindings [ "python" ]
+    ++ extraOutputs;
 
     nativeBuildInputs = [
       cmake
@@ -155,6 +157,7 @@ let
     "extraNativeBuildInputs"
     "extraPropagatedBuildInputs"
     "extraCmakeFlags"
+    "extraOutputs"
     "excludeDependencies"
     "hasPythonBindings"
     "meta"
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 782cc41d9c23..2f1de255e761 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -41,12 +41,7 @@ mkKdeDerivation {
     })
   ];
 
-  outputs = [
-    "out"
-    "dev"
-    "devtools"
-    "sessions"
-  ];
+  extraOutputs = [ "sessions" ];
 
   postInstall = ''
     # Prevent patching this shell file, it only is used by sourcing it from /bin/sh.
