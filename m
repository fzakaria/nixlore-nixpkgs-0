From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] evolution-data-server: add evolution to `passthru.tests`
Date: Fri, 06 Nov 2026 18:25:30 +0000
Message-ID: <584116.patch.e05d31e20c0e@nixpkgs.nixlore.dev>
In-Reply-To: <584116@nixpkgs.nixlore.dev>
References: <584116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584116/commits/e05d31e20c0e3c5be132583e7decc4d4a928d957
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evolution-data-server/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ev/evolution-data-server/package.nix b/pkgs/by-name/ev/evolution-data-server/package.nix
index 6f065c216d64..fbfa38d43f24 100644
--- a/pkgs/by-name/ev/evolution-data-server/package.nix
+++ b/pkgs/by-name/ev/evolution-data-server/package.nix
@@ -47,6 +47,7 @@
   protobuf,
   libiconv,
   makeHardcodeGsettingsPatch,
+  evolution,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -189,6 +190,9 @@ stdenv.mkDerivation (finalAttrs: {
       };
       inherit (finalAttrs) src patches;
     };
+    tests = {
+      inherit evolution;
+    };
     updateScript =
       let
         updateSource = gnome.updateScript {
