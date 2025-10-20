From: "Whitespire" <whitespire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kops: drop 1.31, add 1.34, 1.33.0 -> 1.33.1, default 1.34
Date: Mon, 20 Oct 2025 11:26:31 +0000
Message-ID: <453829.patch.23c6cd989677@nixpkgs.nixlore.dev>
In-Reply-To: <453829@nixpkgs.nixlore.dev>
References: <453829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453829/commits/23c6cd98967713e4ff0c8a59c425eee560cf5b5c
X-GitHub-Login: whitespire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/kops/default.nix          | 16 ++++++++--------
 pkgs/top-level/all-packages.nix                  |  4 ++--
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/cluster/kops/default.nix b/pkgs/applications/networking/cluster/kops/default.nix
index 2e08c978fd39..df9ac45c44de 100644
--- a/pkgs/applications/networking/cluster/kops/default.nix
+++ b/pkgs/applications/networking/cluster/kops/default.nix
@@ -70,12 +70,6 @@ in
 rec {
   mkKops = generic;
 
-  kops_1_31 = mkKops rec {
-    version = "1.31.0";
-    sha256 = "sha256-q9megrNXXKJ/YqP/fjPHh8Oji4dPK5M3HLHa+ufwRAM=";
-    rev = "v${version}";
-  };
-
   kops_1_32 = mkKops rec {
     version = "1.32.1";
     sha256 = "sha256-nQKeTDajtUffPBhPrPuaJ+1XWgLDUltwDQDZHkylys4=";
@@ -83,8 +77,14 @@ rec {
   };
 
   kops_1_33 = mkKops rec {
-    version = "1.33.0";
-    sha256 = "sha256-VnnKWcU83yqsKW54Q1tr99/Ln8ppMyB7GLl70rUFGDY=";
+    version = "1.33.1";
+    sha256 = "sha256-hxW6wM7TDedUdJ2mZGkseJncJaBG/AxjYCw1XdBuQK8=";
+    rev = "v${version}";
+  };
+
+  kops_1_34 = mkKops rec {
+    version = "1.34.1";
+    sha256 = "sha256-OFc6g0AYTGU8UQ/pFN59iup/m1uPm60n9ivIAqqNS1w=";
     rev = "v${version}";
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c425e76621f7..10655538dc09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12365,11 +12365,11 @@ with pkgs;
   # Exceptions are versions that we need to keep to allow upgrades from older NixOS releases
   inherit (callPackage ../applications/networking/cluster/kops { })
     mkKops
-    kops_1_31
     kops_1_32
     kops_1_33
+    kops_1_34
     ;
-  kops = kops_1_33;
+  kops = kops_1_34;
 
   lilypond-unstable-with-fonts = lilypond-with-fonts.override {
     lilypond = lilypond-unstable;
