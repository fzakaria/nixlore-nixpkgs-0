From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] {dvc,-with-remotes}: migrate to by-name
Date: Wed, 22 Oct 2025 13:54:05 +0000
Message-ID: <454559.patch.4bf8340b1f3f@nixpkgs.nixlore.dev>
In-Reply-To: <454559@nixpkgs.nixlore.dev>
References: <454559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454559/commits/4bf8340b1f3f5f2422da26adc244eca0b47b2f35
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dv/dvc-with-remotes/package.nix |  9 +++++++++
 pkgs/by-name/dv/dvc/package.nix              | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix              |  9 ---------
 3 files changed, 24 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/dv/dvc-with-remotes/package.nix
 create mode 100644 pkgs/by-name/dv/dvc/package.nix

diff --git a/pkgs/by-name/dv/dvc-with-remotes/package.nix b/pkgs/by-name/dv/dvc-with-remotes/package.nix
new file mode 100644
index 000000000000..d654a99610ca
--- /dev/null
+++ b/pkgs/by-name/dv/dvc-with-remotes/package.nix
@@ -0,0 +1,9 @@
+{
+  dvc,
+}:
+dvc.override {
+  enableGoogle = true;
+  enableAWS = true;
+  enableAzure = true;
+  enableSSH = true;
+}
diff --git a/pkgs/by-name/dv/dvc/package.nix b/pkgs/by-name/dv/dvc/package.nix
new file mode 100644
index 000000000000..fa52fa23a4d0
--- /dev/null
+++ b/pkgs/by-name/dv/dvc/package.nix
@@ -0,0 +1,15 @@
+{ lib, python3Packages, ... }@args:
+
+let
+  inherit (python3Packages.dvc) override;
+in
+
+python3Packages.toPythonApplication (
+  override (
+    removeAttrs args [
+      "lib"
+      "python3Packages"
+    ]
+    // lib.intersectAttrs (lib.functionArgs override) args
+  )
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ff2404eb4ca..e60964e4e0e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1902,15 +1902,6 @@ with pkgs;
 
   inherit (ocamlPackages) dune_2 dune_3 dune-release;
 
-  dvc = with python3.pkgs; toPythonApplication dvc;
-
-  dvc-with-remotes = dvc.override {
-    enableGoogle = true;
-    enableAWS = true;
-    enableAzure = true;
-    enableSSH = true;
-  };
-
   easycrypt = callPackage ../applications/science/logic/easycrypt {
     why3 = pkgs.why3.override {
       ideSupport = false;
