From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fvm: refactor
Date: Wed, 26 Aug 2026 07:23:19 +0000
Message-ID: <556660.patch.5ebc3d65955b@nixpkgs.nixlore.dev>
In-Reply-To: <556660@nixpkgs.nixlore.dev>
References: <556660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556660/commits/5ebc3d65955b1e261164193f5ee7a8ccfebd29a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvm/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
index d9c30c80eff5..e449474cb249 100644
--- a/pkgs/by-name/fv/fvm/package.nix
+++ b/pkgs/by-name/fv/fvm/package.nix
@@ -8,19 +8,16 @@
   nix-update-script,
 }:
 
-let
+buildDartApplication (finalAttrs: {
+  pname = "fvm";
   version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "conceptadev";
     repo = "fvm";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-SAWWKNbE/TyrP5bcIdDeAZa6/3d4D/Ru1PbcPvy9EDo=";
   };
-in
-buildDartApplication {
-  pname = "fvm";
-  inherit version src;
 
   pubspecLock = lib.importJSON ./pubspec.lock.json;
 
@@ -28,7 +25,7 @@ buildDartApplication {
     pubspecSource =
       runCommand "pubspec.lock.json"
         {
-          inherit src;
+          inherit (finalAttrs) src;
           nativeBuildInputs = [ yq-go ];
         }
         ''
@@ -52,4 +49,4 @@ buildDartApplication {
     mainProgram = "fvm";
     maintainers = [ ];
   };
-}
+})
