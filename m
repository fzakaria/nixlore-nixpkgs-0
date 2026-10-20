From: "XYenon" <i@xyenon.bid>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-fast-build: fix makeWrapperArgs for __structuredAttrs
Date: Tue, 20 Oct 2026 02:52:35 +0000
Message-ID: <576207.patch.40233445120e@nixpkgs.nixlore.dev>
In-Reply-To: <576207@nixpkgs.nixlore.dev>
References: <576207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576207/commits/40233445120e487e0ba673cb0739c394b4df64e1
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-fast-build/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nix-fast-build/package.nix b/pkgs/by-name/ni/nix-fast-build/package.nix
index 9ae53f2d7346..6fe54a243187 100644
--- a/pkgs/by-name/ni/nix-fast-build/package.nix
+++ b/pkgs/by-name/ni/nix-fast-build/package.nix
@@ -25,13 +25,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
   makeWrapperArgs = [
     "--prefix"
     "PATH"
-    ": ${
-      lib.makeBinPath [
-        nix-eval-jobs
-        nix-eval-jobs.nix
-        bashInteractive
-      ]
-    }"
+    ":"
+    (lib.makeBinPath [
+      nix-eval-jobs
+      nix-eval-jobs.nix
+      bashInteractive
+    ])
   ];
 
   nativeCheckInputs = with python3Packages; [
