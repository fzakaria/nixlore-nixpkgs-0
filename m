From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.libcap_ng: init at 0.9.3
Date: Mon, 27 Jul 2026 12:22:05 +0000
Message-ID: <546283.patch.6432c4c6cc16@nixpkgs.nixlore.dev>
In-Reply-To: <546283@nixpkgs.nixlore.dev>
References: <546283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546283/commits/6432c4c6cc163a4bb8d8b314c01ccaef2133ff93
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcap_ng/package.nix |  1 +
 pkgs/top-level/python-packages.nix    | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/pkgs/by-name/li/libcap_ng/package.nix b/pkgs/by-name/li/libcap_ng/package.nix
index 17dd86606054..e0935f44c6dc 100644
--- a/pkgs/by-name/li/libcap_ng/package.nix
+++ b/pkgs/by-name/li/libcap_ng/package.nix
@@ -66,6 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     updateScript = nix-update-script { };
     tests = {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+      python = python3Packages.libcap_ng;
     };
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b5a87b09493..5749cb1f22d1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9210,6 +9210,19 @@ self: super: with self; {
 
   libbs = callPackage ../development/python-modules/libbs { };
 
+  libcap_ng = callPackage (
+    {
+      python,
+      pythonImportsCheckHook,
+    }@python3Packages:
+    toPythonModule (
+      pkgs.libcap_ng.override {
+        withPython = true;
+        inherit python3Packages;
+      }
+    )
+  ) { };
+
   libcloud = callPackage ../development/python-modules/libcloud { };
 
   libcomps = lib.pipe pkgs.libcomps [
