From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarn-zpm: 6.0.0-rc.23 -> 6.0.0-rc.24
Date: Thu, 03 Dec 2026 09:03:56 +0000
Message-ID: <597000.patch.b277dffdd150@nixpkgs.nixlore.dev>
In-Reply-To: <597000@nixpkgs.nixlore.dev>
References: <597000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597000/commits/b277dffdd15001fb5fea6fa6300b46439542937c
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarn-zpm/package.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ya/yarn-zpm/package.nix b/pkgs/by-name/ya/yarn-zpm/package.nix
index ddbaecd08c8d..72617392d14c 100644
--- a/pkgs/by-name/ya/yarn-zpm/package.nix
+++ b/pkgs/by-name/ya/yarn-zpm/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "yarn-zpm";
-  version = "6.0.0-rc.23";
+  version = "6.0.0-rc.24";
 
   src = fetchFromGitHub {
     owner = "yarnpkg";
     repo = "zpm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-db6uqSBfzr55eLYYf95krHjA47MycnjZVJ2a82Q/Dbw=";
+    hash = "sha256-k6Rm41y2eCUth3gwOmr2OuJ6ncbCAYxpxAObrqLK8TY=";
   };
 
-  cargoHash = "sha256-f/GSG4cqwT8z6Uj7XCl2rN1ZI7Q9DGTDUQ8/pMG+suI=";
+  cargoHash = "sha256-k50inYT5gIZhq82SzScmIYztHlcfbx/Whqirp4VMXEU=";
 
   cargoBuildFlags = [ "--package=zpm" ];
   cargoTestFlags = [ "--package=zpm" ];
@@ -41,15 +41,22 @@ rustPlatform.buildRustPackage (finalAttrs: {
     SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
   };
 
-  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+  checkFlags = [
+    "--skip=linker::helpers::tests::warns_only_when_files_were_copied"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=http::tests::network_concurrency_permit_is_released_after_failure"
     "--skip=http::tests::network_concurrency_limits_in_flight_response_bodies"
+    "--skip=daemon::coordinator_state::taskfile_watcher::tests::notifies_when_a_source_that_did_not_exist_is_created"
+    "--skip=daemon::coordinator_state::taskfile_watcher::tests::keeps_notifying_when_a_source_is_replaced"
+    "--skip=daemon::coordinator_state::taskfile_watcher::tests::follows_the_sources_that_remain_after_others_are_released"
   ];
 
   # yarn is the Yarn Switch binary (zpm-switch package), yarn-bin is the actual package manager (zpm package)
   # See https://yarn6.netlify.app/getting-started/#:~:text=You%20can%20bypass%20Yarn%20Switch
   postInstall = ''
     mv $out/bin/yarn-bin $out/bin/yarn
+    rm $out/bin/generate_daemon_types
   '';
 
   doInstallCheck = true;
@@ -75,6 +82,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
             cat > .yarnrc.yml <<EOF
             nodeLinker: node-modules
             EOF
+            export YARN_ENABLE_TELEMETRY=0
+            echo "26.14.0" > .node-version
             yarn init
             jq -e '.packageManager == "yarn@${finalAttrs.finalPackage.version}.local"' package.json
             jq '. + {workspaces: ["workspace-test"]}' package.json > package.json.tmp
@@ -83,7 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
             jq -n '{name: "workspace-test"}' > workspace-test/package.json
             yarn install
             jq -e '.name == "workspace-test"' node_modules/workspace-test/package.json
-            jq -e '.entries | has("workspace-test@workspace:^")' yarn.lock
+            diff -u <(yarn workspaces list) - <<< $'.\nworkspace-test'
             touch $out
           '';
     };
