From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agent-browser: 0.41.0 -> 0.41.1
Date: Mon, 02 Nov 2026 08:15:37 +0000
Message-ID: <582131.patch.b1240ec4aa09@nixpkgs.nixlore.dev>
In-Reply-To: <582131@nixpkgs.nixlore.dev>
References: <582131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582131/commits/b1240ec4aa09ec1bb6ef39887079ad9982ef9007
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ag/agent-browser/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/agent-browser/package.nix b/pkgs/by-name/ag/agent-browser/package.nix
index 204294f16004..3e5b5a871df0 100644
--- a/pkgs/by-name/ag/agent-browser/package.nix
+++ b/pkgs/by-name/ag/agent-browser/package.nix
@@ -8,6 +8,7 @@
   pnpm_11,
   pnpmConfigHook,
   coreutils,
+  darwin,
   geist-font,
   nix-update-script,
   which,
@@ -18,18 +19,18 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "agent-browser";
-  version = "0.41.0";
+  version = "0.41.1";
 
   src = fetchFromGitHub {
     owner = "vercel-labs";
     repo = "agent-browser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-siJ37qavluO6psfgaNTFkOSmL5f+PATFlPNWS7PXF6U=";
+    hash = "sha256-/YPVYdRNhOkW09WF63xhSwELNzv/D1cOvQep5taIlVQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cli";
 
-  cargoHash = "sha256-YMLJ6ykf4IQNDjCNP3E6E5Rj+gLYe9INysbnVFaeqQA=";
+  cargoHash = "sha256-LSBCYZtGjWmQRE7AXRpxEwyDZySEkRsPdTZbH8JIdzc=";
 
   # Place the pre-built dashboard where RustEmbed expects it
   postUnpack = ''
@@ -52,7 +53,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeCheckInputs = [
     writableTmpDirAsHomeHook
-  ];
+  ]
+  # `install` probes the macOS version with `sw_vers`.
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
 
   # Some tests use a shared state that makes them flaky when run concurrently.
   dontUseCargoParallelTests = true;
@@ -92,7 +95,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         inherit pnpm;
         pnpmWorkspaces = [ "dashboard" ];
         fetcherVersion = 4;
-        hash = "sha256-iaZzDTeRzz3NocNNypzsHfJthyhVT2EA7wNnu4kbY30=";
+        hash = "sha256-9PXr76pm/3QR25tSxP0uqV462UGraSbhCRigpg2kbww=";
       };
 
       pnpmWorkspaces = [ "dashboard" ];
