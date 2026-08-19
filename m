From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] teamtype: 0.9.1 -> 0.9.2
Date: Wed, 19 Aug 2026 04:50:29 +0000
Message-ID: <554176.patch.d3b1672cb629@nixpkgs.nixlore.dev>
In-Reply-To: <554176@nixpkgs.nixlore.dev>
References: <554176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554176/commits/d3b1672cb629ed79b460fbb56be07d422aa9bd9f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/teamtype/teamtype/releases/tag/v0.9.2
Diff: https://github.com/teamtype/teamtype/compare/v0.9.1...v0.9.2
(cherry picked from commit 07ec624b825abeccb0210c664d623ebb5fd1c07d)
---
 pkgs/by-name/te/teamtype/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/teamtype/package.nix b/pkgs/by-name/te/teamtype/package.nix
index 0cc194af9771..48a847e1075e 100644
--- a/pkgs/by-name/te/teamtype/package.nix
+++ b/pkgs/by-name/te/teamtype/package.nix
@@ -11,18 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "teamtype";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchFromGitHub {
     owner = "teamtype";
     repo = "teamtype";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-74MufpLTACkPevzOyaXw2Rr7S7VvaFEYHEyTQYwKVT8=";
+    hash = "sha256-FsT1ako/3EIPynWuBqCSiwaZtMnsd7ypJnrh+4EDRwM=";
   };
 
-  sourceRoot = "${finalAttrs.src.name}/daemon";
-
-  cargoHash = "sha256-OIOffnCC9PlT/SXPOuTnKx3feZnkHP+jzbQIJWX0tzk=";
+  cargoHash = "sha256-gphTpVKbmfYJSUasOCtNgyMKI9JU/if8KcH7Lu3Svjs=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -52,6 +50,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
+  # E2E Tests fail reporting:
+  # Before running e2e tests you must build /build/source/target/debug/teamtype
+  checkFlags = [
+    "--skip=nvim_processes_deltas_correctly"
+    "--skip=nvim_sends_correct_delta"
+    "--skip=nvim_sends_something_to_socket"
+    "--skip=plugin_loaded"
+    "--skip=teamtype_executable_from_nvim"
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
