From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] netboxPlugins.netbox-lists: migrate to finalAttrs
Date: Tue, 09 Jun 2026 15:25:37 +0000
Message-ID: <529981.patch.befb7b839b63@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981/commits/befb7b839b635bda879bdcf8d5f88fbda4a64daf
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-lists/package.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
index 479dc69f1ab5..1ea85a1d8dfb 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
@@ -9,7 +9,7 @@
   django-polymorphic,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-lists";
   version = "4.0.4";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "devon-mar";
     repo = "netbox-lists";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-RRUuvoeB3xfqlZr1v1zpRdmVZK9av52ZsADOh9s4toQ=";
   };
 
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "NetBox plugin to generate IP and prefix lists. Integrates with Ansible, Terraform, Prometheus, Oxidized and more";
     homepage = "https://github.com/devon-mar/netbox-lists";
-    changelog = "https://github.com/devon-mar/netbox-lists/releases/tag/${src.tag}";
+    changelog = "https://github.com/devon-mar/netbox-lists/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
   };
-}
+})
