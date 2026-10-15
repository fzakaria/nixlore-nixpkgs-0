From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-zpm: 6.0.0-rc.22 -> 6.0.0-rc.23
Date: Thu, 15 Oct 2026 07:14:46 +0000
Message-ID: <574313.patch.f028cff7568f@nixpkgs.nixlore.dev>
In-Reply-To: <574313@nixpkgs.nixlore.dev>
References: <574313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574313/commits/f028cff7568f3ea2e5d1afff5cf4eb329bac1907
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-zpm/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
index 55c0a1257dbe..0b5de2a5eec3 100644
--- a/pkgs/by-name/ya/yarn-zpm/package.nix
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -8,24 +8,29 @@
   rustPlatform,
   versionCheckHook,
   stdenv,
+  cacert,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-zpm";
-  version = "6.0.0-rc.22";
+  version = "6.0.0-rc.23";
 
   src = fetchFromGitHub {
     owner = "yarnpkg";
     repo = "zpm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hUofl9mo/lBHasVR/7/2l8fek0dHr2E0aiSq28R+uVk=";
+    hash = "sha256-db6uqSBfzr55eLYYf95krHjA47MycnjZVJ2a82Q/Dbw=";
   };
 
-  cargoHash = "sha256-OhlTQ/NMXwUnvyEJv20hPN7g1eaZWIQdJcWWDeKOK+s=";
+  cargoHash = "sha256-f/GSG4cqwT8z6Uj7XCl2rN1ZI7Q9DGTDUQ8/pMG+suI=";
 
   cargoBuildFlags = [ "--package=zpm" ];
   cargoTestFlags = [ "--package=zpm" ];
 
+  env = {
+    SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  };
+
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=http::tests::network_concurrency_permit_is_released_after_failure"
     "--skip=http::tests::network_concurrency_limits_in_flight_response_bodies"
@@ -46,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       simple-test =
         runCommand "yarn-zpm-simple-test"
           {
+            env = finalAttrs.env;
             nativeBuildInputs = [
               jq
               gitMinimal
@@ -67,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
             jq -n '{name: "workspace-test"}' > workspace-test/package.json
             yarn install
             jq -e '.name == "workspace-test"' node_modules/workspace-test/package.json
-            jq -e '.project.workspaces | has("workspace-test")' yarn.lock
+            jq -e '.entries | has("workspace-test@workspace:^")' yarn.lock
             touch $out
           '';
     };
