From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/release: do not hardcode system of pkgs to x86_64-linux
Date: Thu, 27 Nov 2025 13:39:22 +0000
Message-ID: <465607.patch.b1c0a586c8d9@nixpkgs.nixlore.dev>
In-Reply-To: <465607@nixpkgs.nixlore.dev>
References: <465607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465607/commits/b1c0a586c8d987ebe635fa5e71cb7f61876bb51f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/release.nix b/nixos/release.nix
index 0fcc22981be5..e2ed126a8067 100644
--- a/nixos/release.nix
+++ b/nixos/release.nix
@@ -1,6 +1,8 @@
 with import ../lib;
 
 {
+  pkgs ? import ./.. { system = "x86_64-linux"; },
+
   nixpkgs ? {
     outPath = cleanSource ./..;
     revCount = 708350;
@@ -71,8 +73,6 @@ let
     map allTestsForSystem (if attrNamesOnly then [ (head supportedSystems) ] else supportedSystems)
   );
 
-  pkgs = import ./.. { system = "x86_64-linux"; };
-
   versionModule =
     { config, ... }:
     {
