From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] netboxPlugins.netbox-security: migrate to finalAttrs
Date: Tue, 09 Jun 2026 15:25:41 +0000
Message-ID: <529981.patch.be5633c2cbfa@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981/commits/be5633c2cbfaa1f83dea35aea4bf63dda8cd0abf
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-security/package.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
index f179e4c0b1f0..e04649d0444a 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
@@ -9,7 +9,7 @@
   django-polymorphic,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-security";
   version = "1.4.5";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "andy-shady-org";
     repo = "netbox-security";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-DGiuQignYPSTFFm0RkDl5kwYQJNKbRdgdmIZ1DKXkGs=";
   };
 
@@ -37,8 +37,8 @@ buildPythonPackage rec {
   meta = {
     description = "NetBox plugin covering various security and NAT related models";
     homepage = "https://github.com/andy-shady-org/netbox-security";
-    changelog = "https://github.com/andy-shady-org/netbox-security/releases/tag/${src.tag}";
+    changelog = "https://github.com/andy-shady-org/netbox-security/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felbinger ];
   };
-}
+})
