From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] kanidm_1_7: use rust 1.88
Date: Mon, 13 Oct 2025 14:39:15 +0000
Message-ID: <451688.patch.bdd7a9cd55e3@nixpkgs.nixlore.dev>
In-Reply-To: <451688@nixpkgs.nixlore.dev>
References: <451688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451688/commits/bdd7a9cd55e3d9e0f5ad25c768fb44479d741674
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39715fc96586..3096645b9405 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10480,7 +10480,10 @@ with pkgs;
 
   kanidm_1_5 = callPackage ../by-name/ka/kanidm/1_5.nix { kanidm = kanidm_1_5; };
   kanidm_1_6 = callPackage ../by-name/ka/kanidm/1_6.nix { kanidm = kanidm_1_6; };
-  kanidm_1_7 = callPackage ../by-name/ka/kanidm/1_7.nix { kanidm = kanidm_1_7; };
+  kanidm_1_7 = callPackage ../by-name/ka/kanidm/1_7.nix {
+    kanidm = kanidm_1_7;
+    rustPlatform = rustPackages_1_88.rustPlatform;
+  };
 
   kanidmWithSecretProvisioning = kanidmWithSecretProvisioning_1_6;
 
@@ -10494,6 +10497,7 @@ with pkgs;
 
   kanidmWithSecretProvisioning_1_7 = callPackage ../by-name/ka/kanidm/1_7.nix {
     enableSecretProvisioning = true;
+    rustPlatform = rustPackages_1_88.rustPlatform;
   };
 
   knot-resolver = callPackage ../servers/dns/knot-resolver {
