From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootdev-cli: 1.29.6 -> 1.31.1
Date: Mon, 03 Aug 2026 08:19:25 +0000
Message-ID: <548721.patch.419dafc563d5@nixpkgs.nixlore.dev>
In-Reply-To: <548721@nixpkgs.nixlore.dev>
References: <548721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548721/commits/419dafc563d5d5d9e08ba2481e5ab8f5fa07d1dd
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to latest upstream release. Patch TestGetLatestVersionHasOverallTimeout
to use store sleep so the suite passes in the Nix sandbox (fake go helper
resets PATH and hardcodes /bin/sleep).

https://github.com/bootdotdev/bootdev/releases/tag/v1.31.1
---
 pkgs/by-name/bo/bootdev-cli/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bootdev-cli/package.nix b/pkgs/by-name/bo/bootdev-cli/package.nix
index a3f7ea187781..3094ac5c16cd 100644
--- a/pkgs/by-name/bo/bootdev-cli/package.nix
+++ b/pkgs/by-name/bo/bootdev-cli/package.nix
@@ -7,17 +7,18 @@
   nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
+  coreutils,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "bootdev-cli";
-  version = "1.29.6";
+  version = "1.31.1";
 
   src = fetchFromGitHub {
     owner = "bootdotdev";
     repo = "bootdev";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uoFnhcJvvY+lb8VLv0kPI8hp4H8XfQOY5R83Rj17gfw=";
+    hash = "sha256-0koZYMQxCHPtB44OYhiD9+nYAyHWXbyQd2xhdqnOqEw=";
   };
 
   vendorHash = "sha256-ZDioEU5uPCkd+kC83cLlpgzyOsnpj2S7N+lQgsQb8uY=";
@@ -32,6 +33,14 @@ buildGoModule (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  # TestGetLatestVersionHasOverallTimeout writes a fake go helper that runs
+  # /bin/sleep; that path is missing in the Nix sandbox, and the test also
+  # resets PATH so a bare "sleep" would not help. Point at store sleep.
+  postPatch = ''
+    substituteInPlace version/version_test.go \
+      --replace-fail 'exec /bin/sleep 5' 'exec ${lib.getExe' coreutils "sleep"} 5'
+  '';
+
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     for shell in bash fish zsh; do
       installShellCompletion --cmd bootdev --"$shell" <($out/bin/bootdev completion "$shell")
@@ -42,6 +51,9 @@ buildGoModule (finalAttrs: {
   versionCheckProgram = "${placeholder "out"}/bin/bootdev";
   doInstallCheck = true;
 
+  # checks tests use httptest.NewServer (bind localhost)
+  __darwinAllowLocalNetworking = true;
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
