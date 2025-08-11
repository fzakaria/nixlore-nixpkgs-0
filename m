From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanillatd: deprecate phases
Date: Mon, 11 Aug 2025 20:25:20 +0000
Message-ID: <432921.patch.87de4f75663f@nixpkgs.nixlore.dev>
In-Reply-To: <432921@nixpkgs.nixlore.dev>
References: <432921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432921/commits/87de4f75663fa52c76e77c61e099f81bae747113
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanillatd/package.nix           | 3 +--
 pkgs/by-name/va/vanillatd/passthru-packages.nix | 5 ++---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index abc618638afb..4c336c2c1204 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -141,8 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
           buildInputs = [ dataDerivation ] ++ finalAttrs.buildInputs;
           nativeBuildInputs = [ rsync ];
 
-          phases = [ "buildPhase" ];
-          buildPhase =
+          buildCommand =
             let
               Default_Data_Path =
                 if stdenv.hostPlatform.isDarwin then
diff --git a/pkgs/by-name/va/vanillatd/passthru-packages.nix b/pkgs/by-name/va/vanillatd/passthru-packages.nix
index 145871ef806e..f1d34e1d274f 100644
--- a/pkgs/by-name/va/vanillatd/passthru-packages.nix
+++ b/pkgs/by-name/va/vanillatd/passthru-packages.nix
@@ -8,10 +8,9 @@
 }:
 builtins.mapAttrs
   (
-    name: buildPhase:
+    name: buildCommand:
     stdenvNoCC.mkDerivation {
-      inherit name buildPhase;
-      phases = [ "buildPhase" ];
+      inherit name buildCommand;
       nativeBuildInputs = [ unar ];
       meta = {
         sourceProvenance = with lib.sourceTypes; [
