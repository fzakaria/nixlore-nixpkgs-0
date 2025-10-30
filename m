From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] config.{white,black}listedLicenses: introduce via mkRenamedOptionModuleWith
Date: Thu, 30 Oct 2025 16:44:05 +0000
Message-ID: <457038.patch.2386ea3532e0@nixpkgs.nixlore.dev>
In-Reply-To: <457038@nixpkgs.nixlore.dev>
References: <457038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457038/commits/2386ea3532e0630f666fbe036a74459255421402
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/top-level/config.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 68f59038d572..47fd09845391 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -13,6 +13,7 @@ let
     literalExpression
     mapAttrsToList
     mkOption
+    mkRenamedOptionModuleWith
     optionals
     types
     ;
@@ -374,6 +375,19 @@ let
 in
 {
 
+  imports = [
+    (mkRenamedOptionModuleWith {
+      from = [ "whitelistedLicenses" ];
+      to = [ "allowlistedLicenses" ];
+      sinceRelease = 2511;
+    })
+    (mkRenamedOptionModuleWith {
+      from = [ "blacklistedLicenses" ];
+      to = [ "blocklistedLicenses" ];
+      sinceRelease = 2511;
+    })
+  ];
+
   freeformType =
     let
       t = types.lazyAttrsOf types.raw;
