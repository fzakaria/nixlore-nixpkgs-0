From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal_1_19: init at 1.19.1
Date: Wed, 28 Jan 2026 14:44:15 +0000
Message-ID: <484749.patch.f1595bd392f0@nixpkgs.nixlore.dev>
In-Reply-To: <484749@nixpkgs.nixlore.dev>
References: <484749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484749/commits/f1595bd392f0a5751a2e05d2db5b5f502809e7d6
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 11 ++++++++++-
 pkgs/top-level/all-packages.nix                |  1 +
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index d89d7fa66851..5c24c6649580 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -19,6 +19,7 @@
   llvmPackages_19,
   llvmPackages_20,
   llvmPackages_21,
+  llvmPackages_22,
   makeWrapper,
   openssl,
   pcre2,
@@ -332,5 +333,13 @@ rec {
     doCheck = false;
   };
 
-  crystal = crystal_1_18;
+  crystal_1_19 = generic {
+    version = "1.19.1";
+    sha256 = "sha256-vMS2GJb6c6RvflDSS2EWHsERJ0rvzZMVm50gaTXRs4Y=";
+    binary = binaryCrystal_1_10;
+    llvmPackages = llvmPackages_22;
+    doCheck = false;
+  };
+
+  crystal = crystal_1_19;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a9367873dca2..ac75aea042af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4033,6 +4033,7 @@ with pkgs;
     crystal_1_16
     crystal_1_17
     crystal_1_18
+    crystal_1_19
     crystal
     ;
 
