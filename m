From: "Omar Jatoi" <git@omarjatoi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] namespace-cli: fix version command
Date: Wed, 18 Nov 2026 01:59:10 +0000
Message-ID: <589726.patch.9b7420c2e5af@nixpkgs.nixlore.dev>
In-Reply-To: <589726@nixpkgs.nixlore.dev>
References: <589726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589726/commits/9b7420c2e5afe8601da32e5a84177052bb6abe6c
X-GitHub-Login: omarjatoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/na/namespace-cli/package.nix | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/namespace-cli/package.nix b/pkgs/by-name/na/namespace-cli/package.nix
index c17f2e018d38..343bd3828893 100644
--- a/pkgs/by-name/na/namespace-cli/package.nix
+++ b/pkgs/by-name/na/namespace-cli/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
+  versionCheckHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -12,11 +13,25 @@ buildGoModule (finalAttrs: {
     owner = "namespacelabs";
     repo = "foundation";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kVPudBZ8vAMFYGGWkeavs6jQd4pIoSKqb3kWiMEVnJU=";
+    # Record the commit SHA for `nsc version`, then drop .git for reproducibility
+    leaveDotGit = true;
+    postFetch = ''
+      git -C $out rev-parse HEAD > $out/COMMIT
+      find $out -name .git -print0 | xargs -0 rm -rf
+    '';
+    hash = "sha256-Pe7cF7IEN2+DJ9DHmcEoIFeOs/BLIiM6miTg+v+jm/o=";
   };
 
   vendorHash = "sha256-GDQtz2x5mQpsPbAPmFz4LXWhcrNjTeF85I7v+jDxpTY=";
 
+  # The version code requires vcs.revision from Go's embedded build info,
+  # which is only stamped when building inside a git checkout. Use the
+  # commit recorded at fetch time so `nsc version` (and `nsc doctor`) work.
+  postPatch = ''
+    substituteInPlace internal/cli/version/version.go \
+      --replace-fail 'var revision, buildtime string' "revision, buildtime := \"$(cat COMMIT)\", \"\""
+  '';
+
   subPackages = [
     "cmd/nsc"
     "cmd/ns"
@@ -29,6 +44,10 @@ buildGoModule (finalAttrs: {
     "-X namespacelabs.dev/foundation/internal/cli/version.Tag=v${finalAttrs.version}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
   meta = {
     mainProgram = "nsc";
     maintainers = with lib.maintainers; [ techknowlogick ];
