From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] forgejo-runner: add backward compatibility wrapper
Date: Sat, 29 Nov 2025 13:03:30 +0000
Message-ID: <466258.patch.9cb0ab61f4a9@nixpkgs.nixlore.dev>
In-Reply-To: <466258@nixpkgs.nixlore.dev>
References: <466258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466258/commits/9cb0ab61f4a9a3d8f0fe4ddf929bb013b9c712b1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

git is now an external requirement
---
 pkgs/by-name/fo/forgejo-runner/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
index c994cc7efa7d..935727f31154 100644
--- a/pkgs/by-name/fo/forgejo-runner/package.nix
+++ b/pkgs/by-name/fo/forgejo-runner/package.nix
@@ -6,7 +6,8 @@
   nixosTests,
   versionCheckHook,
   nix-update-script,
-  git,
+  gitMinimal,
+  makeWrapper,
 }:
 
 let
@@ -59,6 +60,8 @@ buildGoModule rec {
 
   vendorHash = "sha256-ReGxoPvW4G6DbFfR2OeeT3tupZkpLpX80zK824oeyVg=";
 
+  nativeBuildInputs = [ makeWrapper ];
+
   # See upstream Makefile
   # https://code.forgejo.org/forgejo/runner/src/branch/main/Makefile
   tags = [
@@ -76,16 +79,20 @@ buildGoModule rec {
     "-skip ${lib.concatStringsSep "|" disabledTests}"
   ];
 
-  nativeCheckInputs = [ git ];
-
   postInstall = ''
     # Fix up go-specific executable naming derived from package name, upstream
     # also calls it `forgejo-runner`
     mv $out/bin/runner $out/bin/forgejo-runner
-    # provide old binary name for compatibility
+
+    # Provide backward compatbility since v12 removed bundled git
+    wrapProgram $out/bin/forgejo-runner --suffix PATH : ${lib.makeBinPath [ gitMinimal ]}
+
+    # Provide old binary name for compatibility
     ln -s $out/bin/forgejo-runner $out/bin/act_runner
   '';
 
+  nativeCheckInputs = [ gitMinimal ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgram = "${placeholder "out"}/bin/${meta.mainProgram}";
