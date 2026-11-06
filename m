From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] zammad: add missing pre and post hooks
Date: Fri, 06 Nov 2026 10:59:31 +0000
Message-ID: <583972.patch.81053b590449@nixpkgs.nixlore.dev>
In-Reply-To: <583972@nixpkgs.nixlore.dev>
References: <583972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583972/commits/81053b590449734ae0fb98cd9ab9a247a4b82cd2
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zammad/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/za/zammad/package.nix b/pkgs/by-name/za/zammad/package.nix
index afe919ab1a8c..ecc839e93b39 100644
--- a/pkgs/by-name/za/zammad/package.nix
+++ b/pkgs/by-name/za/zammad/package.nix
@@ -91,6 +91,8 @@ stdenvNoCC.mkDerivation {
   };
 
   buildPhase = ''
+    runHook preBuild
+
     mkdir redis-work
     pushd redis-work
     redis-server &
@@ -108,9 +110,13 @@ stdenvNoCC.mkDerivation {
     kill $REDIS_PID
     pg_ctl stop -D postgres-work -m immediate
     rm -r redis-work postgres-work
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     cp -R . $out
     rm -rf $out/config/database.yml $out/config/secrets.yml $out/tmp $out/log
     # dataDir will be set in the module, and the package gets overridden there
@@ -119,6 +125,8 @@ stdenvNoCC.mkDerivation {
     ln -s ${dataDir}/log $out/log
     ln -s ${dataDir}/storage $out/storage
     ln -s ${dataDir}/tmp $out/tmp
+
+    runHook postInstall
   '';
 
   passthru = {
