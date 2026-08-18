From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] nix-fast-build: fix makeWrapperArgs
Date: Tue, 18 Aug 2026 19:12:45 +0000
Message-ID: <554025.patch.b0c60012960a@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/b0c60012960a84d7a117d1512e791564f737b923
X-GitHub-Login: dotlambda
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
