From: "Soumadip Das" <soumadip@zohomail.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] autotitle: init at 1.13.0
Date: Tue, 10 Mar 2026 16:36:36 +0000
Message-ID: <498585.patch.e18eb45e4a15@nixpkgs.nixlore.dev>
In-Reply-To: <498585@nixpkgs.nixlore.dev>
References: <498585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498585/commits/e18eb45e4a15f16f54cb46a0977ef1a260ec0abe
X-GitHub-Login: soymadip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       |  5 +++++
 pkgs/by-name/au/autotitle/package.nix | 11 +++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 53f01c93aa9e..453721c8015c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25381,6 +25381,11 @@
     github = "soyouzpanda";
     githubId = 23421201;
   };
+  soymadip = {
+    name = "soymadip";
+    github = "soymadip";
+    githubId = 84225810;
+  };
   soywod = {
     name = "Clément DOUIN";
     email = "clement.douin@posteo.net";
diff --git a/pkgs/by-name/au/autotitle/package.nix b/pkgs/by-name/au/autotitle/package.nix
index e0561ab69f94..3a3e1760ca1c 100644
--- a/pkgs/by-name/au/autotitle/package.nix
+++ b/pkgs/by-name/au/autotitle/package.nix
@@ -2,9 +2,11 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  nix-update-script,
+  go_1_26,
 }:
 
-buildGoModule rec {
+buildGoModule.override { go = go_1_26; } rec {
   pname = "autotitle";
   version = "1.13.0";
   meta = with lib; {
@@ -12,16 +14,17 @@ buildGoModule rec {
     homepage = "https://github.com/mydehq/autotitle";
     license = licenses.gpl3;
     mainProgram = "autotitle";
-    maintainers = with maintainers; [ ]; # Add your Nixpkgs username here
+    maintainers = with maintainers; [ soymadip ];
   };
 
   src = fetchFromGitHub {
     owner = "mydehq";
     repo = "autotitle";
     rev = "v${version}";
-    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # TODO: replace with actual hash from nix build
+    hash = "sha256-Gt9QBms9DcErj1lKP0SRYJOo46LiVyTfpTYlDwPtx7M=";
   };
 
-  vendorHash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="; # TODO: replace with actual vendorHash from nix build
+  vendorHash = "sha256-Wgl6BluSEwwWvhI2TKM26DT2663Z95/5lGF9SVtSY40=";
 
+  passthru.updateScript = nix-update-script { };
 }
