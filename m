From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] netboxPlugins.netbox-data-flows: migrate to finalAttrs
Date: Tue, 09 Jun 2026 15:25:31 +0000
Message-ID: <529981.patch.777782121057@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981/commits/777782121057234f3c65071cc49a4678765c49f1
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-data-flows/package.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
index 0fd9b85b4d18..1d444e76ec38 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
@@ -7,7 +7,7 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-data-flows";
   version = "1.5.2";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "Alef-Burzmali";
     repo = "netbox-data-flows";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-fry8AK0qgPs+QC5L2oilGSY68m1Y9KHWQ/QOzQ7B2+k=";
   };
 
@@ -35,8 +35,8 @@ buildPythonPackage rec {
   meta = {
     description = "NetBox plugin to document data flows between systems and applications";
     homepage = "https://github.com/Alef-Burzmali/netbox-data-flows";
-    changelog = "https://github.com/Alef-Burzmali/netbox-data-flows/releases/tag/${src.tag}";
+    changelog = "https://github.com/Alef-Burzmali/netbox-data-flows/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
   };
-}
+})
