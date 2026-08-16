From: "Henrique Kirch Heck" <me@henriquekh.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/containers: fix warning messages for container registries
Date: Sun, 16 Aug 2026 18:38:31 +0000
Message-ID: <553400.patch.af9de8658a73@nixpkgs.nixlore.dev>
In-Reply-To: <553400@nixpkgs.nixlore.dev>
References: <553400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553400/commits/af9de8658a73563897059eb470af5fcbdc32e48b
X-GitHub-Login: henriquekirchheck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed warning messages that were introduced in the change from `virtualisation.containers.registries.{search,insecure,block}` to `virtualisation.containers.registries.settings` to correctly add `.containers`
---
 nixos/modules/virtualisation/containers.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/virtualisation/containers.nix b/nixos/modules/virtualisation/containers.nix
index 714169c2f554..4b0c59846d2c 100644
--- a/nixos/modules/virtualisation/containers.nix
+++ b/nixos/modules/virtualisation/containers.nix
@@ -78,7 +78,7 @@ in
         description = ''
           List of repositories to search.
 
-          Deprecated, examine {option}`virtualisation.registries.settings` instead.
+          Deprecated, examine {option}`virtualisation.containers.registries.settings` instead.
         '';
       };
 
@@ -89,7 +89,7 @@ in
         description = ''
           List of insecure repositories.
 
-          Deprecated, examine {option}`virtualisation.registries.settings` instead.
+          Deprecated, examine {option}`virtualisation.containers.registries.settings` instead.
         '';
       };
 
@@ -100,7 +100,7 @@ in
         description = ''
           List of blocked repositories.
 
-          Deprecated, examine {option}`virtualisation.registries.settings` instead.
+          Deprecated, examine {option}`virtualisation.containers.registries.settings` instead.
         '';
       };
 
@@ -145,7 +145,7 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    warnings = lib.optional oldRegistriesOptionsUsed "the options virtualisation.registries.search / insecure / block are deprecated. See virtualisation.registries.settings instead.";
+    warnings = lib.optional oldRegistriesOptionsUsed "the options virtualisation.containers.registries.search / insecure / block are deprecated. See virtualisation.containers.registries.settings instead.";
 
     virtualisation.containers.registries.settings = lib.mkIf oldRegistriesOptionsUsed {
       registries = {
