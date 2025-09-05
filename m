From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/modules: agnos use correct type in freeformType
Date: Fri, 05 Sep 2025 16:07:21 +0000
Message-ID: <440462.patch.3e38f2bd5304@nixpkgs.nixlore.dev>
In-Reply-To: <440462@nixpkgs.nixlore.dev>
References: <440462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440462/commits/3e38f2bd530412ac3c71943b4d74f83620869e0e
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/agnos.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/agnos.nix b/nixos/modules/security/agnos.nix
index dbd93afdb263..7697fa5e523f 100644
--- a/nixos/modules/security/agnos.nix
+++ b/nixos/modules/security/agnos.nix
@@ -15,7 +15,7 @@ let
       inherit (lib) types mkOption;
     in
     types.submodule {
-      freeformType = format.type;
+      freeformType = types.attrsOf format.type;
 
       options = {
         email = mkOption {
@@ -53,7 +53,7 @@ let
       inherit (lib) types literalExpression mkOption;
     in
     types.submodule {
-      freeformType = format.type;
+      freeformType = types.attrsOf format.type;
 
       options = {
         domains = mkOption {
@@ -91,7 +91,7 @@ in
       settings = mkOption {
         description = "Settings";
         type = types.submodule {
-          freeformType = format.type;
+          freeformType = types.attrsOf format.type;
 
           options = {
             dns_listen_addr = mkOption {
