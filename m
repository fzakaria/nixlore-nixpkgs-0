From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] netboxPlugins.netbox-contextmenus: migrate to finalAttrs
Date: Tue, 09 Jun 2026 15:25:29 +0000
Message-ID: <529981.patch.e4afd940a7fd@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981/commits/e4afd940a7fd3527950999f9a62321cbe74f91a9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-contextmenus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
index 0a7d57fb11e6..9c6097b6ebeb 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
@@ -7,7 +7,7 @@
   python,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-contextmenus";
   version = "1.4.14";
   pyproject = true;
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PieterL75";
     repo = "netbox_contextmenus";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-YqyxZaHKXhMLDdBTAAKQsCBBSXikxBgcOvXEfa6f+0Y=";
   };
 
@@ -27,8 +27,8 @@ buildPythonPackage rec {
   meta = {
     description = "Netbox plugin to add context buttons to the links, making navigating less clicky";
     homepage = "https://github.com/PieterL75/netbox_contextmenus/";
-    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${src.tag}";
+    changelog = "https://github.com/PieterL75/netbox_contextmenus/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ felbinger ];
   };
-}
+})
