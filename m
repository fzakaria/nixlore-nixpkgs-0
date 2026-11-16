From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nextcloud{33,34,35}: add updateScript
Date: Mon, 16 Nov 2026 17:38:07 +0000
Message-ID: <589104.patch.9978343ba3b4@nixpkgs.nixlore.dev>
In-Reply-To: <589104@nixpkgs.nixlore.dev>
References: <589104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589104/commits/9978343ba3b49e433a5208c1f66a1fed26b1b5a6
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nextcloud/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 27ef2606cfba..f9999baede77 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -3,6 +3,7 @@
   stdenvNoCC,
   fetchurl,
   nixosTests,
+  nix-update-script,
   nextcloud33Packages,
   nextcloud34Packages,
   nextcloud35Packages,
@@ -41,6 +42,12 @@ let
           key: _: (lib.hasSuffix (lib.versions.major version) key)
         ) nixosTests.nextcloud;
         inherit packages;
+        updateScript = nix-update-script {
+          extraArgs = [
+            "--url=https://github.com/nextcloud/server"
+            "--version-regex=^v(${lib.versions.major version}\\.[0-9]+\\.[0-9]+)$"
+          ];
+        };
       };
 
       meta = {
@@ -74,6 +81,4 @@ in
     packages = nextcloud35Packages;
   };
 
-  # tip: get the sha with:
-  # curl  "https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha512" | grep '.tar.bz2'  | cut -f1 -d' ' | xargs nix hash convert --hash-algo sha512 --to sri
 }
