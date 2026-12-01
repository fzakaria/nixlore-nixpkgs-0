From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kanidm: use freeformType for provision options
Date: Tue, 01 Dec 2026 20:18:40 +0000
Message-ID: <596244.patch.18d65fa764cb@nixpkgs.nixlore.dev>
In-Reply-To: <596244@nixpkgs.nixlore.dev>
References: <596244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596244/commits/18d65fa764cb27f0fe31c94451e2538fa379dc1f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/kanidm.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
index 4abb89f3f6b9..f8d3000f8626 100644
--- a/nixos/modules/services/security/kanidm.nix
+++ b/nixos/modules/services/security/kanidm.nix
@@ -549,6 +549,7 @@ in
         default = { };
         type = types.attrsOf (
           types.submodule (groupSubmod: {
+            freeformType = jsonFormat.type;
             options = {
               present = mkPresentOption "group";
 
@@ -587,6 +588,7 @@ in
         default = { };
         type = types.attrsOf (
           types.submodule {
+            freeformType = jsonFormat.type;
             options = {
               present = mkPresentOption "person";
 
@@ -626,6 +628,7 @@ in
         default = { };
         type = types.attrsOf (
           types.submodule {
+            freeformType = jsonFormat.type;
             options = {
               present = mkPresentOption "oauth2 resource server";
 
