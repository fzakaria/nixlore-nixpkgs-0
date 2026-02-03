From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] caringcaribou: Backport fix for using a deprecated API
Date: Tue, 03 Feb 2026 20:05:17 +0000
Message-ID: <486665.patch.a1239b823a07@nixpkgs.nixlore.dev>
In-Reply-To: <486665@nixpkgs.nixlore.dev>
References: <486665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486665/commits/a1239b823a0790494e5acd189208b999f963df01
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/caringcaribou/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caringcaribou/package.nix b/pkgs/by-name/ca/caringcaribou/package.nix
index 58f773c66162..97d6c1239384 100644
--- a/pkgs/by-name/ca/caringcaribou/package.nix
+++ b/pkgs/by-name/ca/caringcaribou/package.nix
@@ -27,6 +27,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
       url = "https://github.com/CaringCaribou/caringcaribou/commit/f05c5cec0e643654587fd346378be2ad69ef4d17.patch";
       hash = "sha256-+XyTpB1HGW1/rzUfn8FuKeOMza5JU11iFWfuzpOzO5c=";
     })
+    # Backport fix that removes the deprecated pkg_resources library usage
+    (fetchpatch {
+      url = "https://github.com/CaringCaribou/caringcaribou/commit/93d9518df4f496efccefd8d637802b99be9fa83c.patch";
+      hash = "sha256-bknn5HfkyU5iDekl8Tq5sdASQx6wXEi+Yhfa4L11vio=";
+    })
   ];
 
   build-system = [
@@ -35,7 +40,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3Packages; [
     python-can
-    setuptools
     doipclient
   ];
 
@@ -45,7 +49,12 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "A friendly automatic security exploration tool";
+    homepage = "https://github.com/CaringCaribou/caringcaribou";
+    changelog = "https://github.com/CaringCaribou/caringcaribou/releases/tag/${finalAttrs.version}";
+    mainProgram = "caringcaribou";
     license = lib.licenses.gpl3Only;
-    maintainer = lib.maintainers.RossSmyth;
+    maintainers = [
+      lib.maintainers.RossSmyth
+    ];
   };
 })
