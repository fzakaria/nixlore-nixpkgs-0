From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] libcec: split out python outputs
Date: Mon, 12 Oct 2026 18:21:40 +0000
Message-ID: <573303.patch.851acdaae389@nixpkgs.nixlore.dev>
In-Reply-To: <573303@nixpkgs.nixlore.dev>
References: <573303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573303/commits/851acdaae389e46aff52254647911f352a7cbe84
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcec/package.nix |  9 +++++++++
 pkgs/top-level/python-packages.nix | 13 +++++++------
 2 files changed, 16 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libcec/package.nix b/pkgs/by-name/li/libcec/package.nix
index cf2ae1d383a9..a0ea718d604a 100644
--- a/pkgs/by-name/li/libcec/package.nix
+++ b/pkgs/by-name/li/libcec/package.nix
@@ -51,10 +51,19 @@ stdenv.mkDerivation (finalAttrs: {
     "-DHAVE_LINUX_API=1"
   ];
 
+  postFixup = lib.optionalString pythonSupport ''
+    moveToOutput "lib/${python3.libPrefix}" "$python"
+    moveToOutput "bin/pyCecClient" "$python_bin"
+  '';
+
   outputs = [
     "out"
     "bin"
     "dev"
+  ]
+  ++ lib.optionals pythonSupport [
+    "python"
+    "python_bin"
   ];
 
   meta = {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ee036578c4a5..d0828d12a4c1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9624,12 +9624,13 @@ self: super: with self; {
     )
   ) { };
 
-  libcec = toPythonModule (
-    pkgs.libcec.override {
-      python3 = python;
-      pythonSupport = true;
-    }
-  );
+  libcec =
+    (toPythonModule (
+      pkgs.libcec.override {
+        python3 = python;
+        pythonSupport = true;
+      }
+    )).python;
 
   libcloud = callPackage ../development/python-modules/libcloud { };
 
