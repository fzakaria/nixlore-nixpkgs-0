From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] nix-fast-build: fix makeWrapperArgs
Date: Wed, 07 Oct 2026 18:13:30 +0000
Message-ID: <571450.patch.213bf9b0bb1d@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/213bf9b0bb1dfcc577c64fab7a13b2993ccd58c2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-fast-build/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
index 6fe54a243187..9ae53f2d7346 100644
--- a/pkgs/by-name/ni/nix-fast-build/package.nix
+++ b/pkgs/by-name/ni/nix-fast-build/package.nix
@@ -25,12 +25,13 @@ python3Packages.buildPythonApplication (finalAttrs: {
   makeWrapperArgs = [
     "--prefix"
     "PATH"
-    ":"
-    (lib.makeBinPath [
-      nix-eval-jobs
-      nix-eval-jobs.nix
-      bashInteractive
-    ])
+    ": ${
+      lib.makeBinPath [
+        nix-eval-jobs
+        nix-eval-jobs.nix
+        bashInteractive
+      ]
+    }"
   ];
 
   nativeCheckInputs = with python3Packages; [
