From: "Miroslav Vadkerti" <mvadkert@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toolhive: set version via `ldflags`
Date: Mon, 26 Oct 2026 11:00:50 +0000
Message-ID: <579177.patch.9fa1390c1a35@nixpkgs.nixlore.dev>
In-Reply-To: <579177@nixpkgs.nixlore.dev>
References: <579177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579177/commits/9fa1390c1a358a5f16a0cb25340d9304922b950d
X-GitHub-Login: thrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it `thv version` reports `build-unknown` and prints a "local
build" banner, and the User-Agent sent to registries says
`ToolHive/build-unknown`. Pass `pkg/versions.Version` the way upstream
release builds do, and make the version test check the real version.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Miroslav Vadkerti <mvadkert@redhat.com>
---
 pkgs/by-name/to/toolhive/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/toolhive/package.nix b/pkgs/by-name/to/toolhive/package.nix
index aa051e4af58e..29a512a506b0 100644
--- a/pkgs/by-name/to/toolhive/package.nix
+++ b/pkgs/by-name/to/toolhive/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   nix-update-script,
   testers,
-  toolhive,
 }:
 
 buildGoModule (finalAttrs: {
@@ -20,6 +19,12 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-OU9Oyo54RIFGakO0sTcm+oPrg/80jXdz2DxFWhcYq88=";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/stacklok/toolhive/pkg/versions.Version=v${finalAttrs.version}"
+  ];
+
   # Build only the main CLI and operator binaries
   subPackages = [
     "cmd/thv"
@@ -32,9 +37,9 @@ buildGoModule (finalAttrs: {
     updateScript = nix-update-script { };
     tests = {
       version = testers.testVersion {
-        package = toolhive;
+        package = finalAttrs.finalPackage;
         command = "thv version";
-        version = "ToolHive build-unknown";
+        version = "ToolHive v${finalAttrs.version}";
       };
     };
   };
