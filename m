From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] netboxPlugins.netbox-reorder-rack: migrate to finalAttrs
Date: Tue, 09 Jun 2026 15:25:38 +0000
Message-ID: <529981.patch.c15120862e0e@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981/commits/c15120862e0e15633d66137f674d69402d395721
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix  | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
index 1bac84933d94..9e41b6cef014 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
@@ -7,7 +7,7 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-reorder-rack";
   version = "1.1.4";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-reorder-rack";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-lWC+Br66POJe3M8L+Pt5D1pWBr9qSpRLn2TcVMXKje4=";
   };
 
@@ -36,7 +36,8 @@ buildPythonPackage rec {
   meta = {
     description = "NetBox plugin to allow users to reorder devices within a rack using a drag and drop UI";
     homepage = "https://github.com/netbox-community/netbox-reorder-rack";
+    changelog = "https://github.com/netbox-community/netbox-reorder-rack/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ minijackson ];
   };
-}
+})
