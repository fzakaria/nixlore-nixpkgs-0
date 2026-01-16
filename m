From: "Vincent Demeester" <vincent@sbr.pm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gosmee: migrate to finalAttrs pattern and add best practices
Date: Fri, 16 Jan 2026 22:53:20 +0000
Message-ID: <480838.patch.3b83e6257fbc@nixpkgs.nixlore.dev>
In-Reply-To: <480838@nixpkgs.nixlore.dev>
References: <480838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480838/commits/3b83e6257fbcb420d32b762abfb12b7a928bf282
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use finalAttrs pattern instead of rec for better self-referencing
- Change rev to tag for more semantic git fetching
- Add versionCheckHook to verify binary functionality post-install
- Add nix-update-script for automated version updates
- Add changelog URL and mainProgram to meta
- Improve consistency with modern nixpkgs patterns (following lazyworktree)

Signed-off-by: Vincent Demeester <vincent@sbr.pm>
---
 pkgs/by-name/go/gosmee/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/go/gosmee/package.nix b/pkgs/by-name/go/gosmee/package.nix
index 6a557f1e5a9b..58873a37dd07 100644
--- a/pkgs/by-name/go/gosmee/package.nix
+++ b/pkgs/by-name/go/gosmee/package.nix
@@ -4,24 +4,27 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "gosmee";
   version = "0.28.3";
 
   src = fetchFromGitHub {
     owner = "chmouel";
     repo = "gosmee";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-97Z/q0cOX4zPGYaeAKqxm3sb7WfJ1fpUcMhuqHsPG1c=";
   };
+
   vendorHash = null;
 
   nativeBuildInputs = [ installShellFiles ];
 
   postPatch = ''
-    printf ${version} > gosmee/templates/version
+    printf ${finalAttrs.version} > gosmee/templates/version
   '';
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
@@ -31,13 +34,20 @@ buildGoModule rec {
       --zsh <($out/bin/gosmee completion zsh)
   '';
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Command line server and client for webhooks deliveries (and https://smee.io)";
     homepage = "https://github.com/chmouel/gosmee";
+    changelog = "https://github.com/chmouel/gosmee/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       vdemeester
       chmouel
     ];
+    mainProgram = "gosmee";
   };
-}
+})
