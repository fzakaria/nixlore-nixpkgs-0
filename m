From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/16] netboxPlugins.netbox-lifecycle: migrate to finalAttrs
Date: Tue, 09 Jun 2026 15:25:36 +0000
Message-ID: <529981.patch.8a3e15001395@nixpkgs.nixlore.dev>
In-Reply-To: <529981@nixpkgs.nixlore.dev>
References: <529981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529981/commits/8a3e15001395a7d374e060b371bffb5313b891ae
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-lifecycle/package.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
index e23fdd81a696..c744d28dc46b 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lifecycle/package.nix
@@ -9,7 +9,7 @@
   django-polymorphic,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "netbox-lifecycle";
   version = "1.1.9";
   pyproject = true;
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "DanSheps";
     repo = "netbox-lifecycle";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-iCBlwhaf6IFdni7FQyRPtRJVwt04w0Jc4R0CeQlIWCY=";
   };
 
@@ -39,8 +39,8 @@ buildPythonPackage rec {
   meta = {
     description = "NetBox plugin for managing Hardware EOL/EOS, and Support Contracts";
     homepage = "https://github.com/DanSheps/netbox-lifecycle";
-    changelog = "https://github.com/DanSheps/netbox-lifecycle/releases/tag/${src.tag}";
+    changelog = "https://github.com/DanSheps/netbox-lifecycle/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ felbinger ];
   };
-}
+})
