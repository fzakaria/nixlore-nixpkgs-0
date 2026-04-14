From: "Zane Dufour" <zane@znd4.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] television: add shell init scripts for bash, fish, and zsh
Date: Tue, 14 Apr 2026 15:08:17 +0000
Message-ID: <509998.patch.3877984214de@nixpkgs.nixlore.dev>
In-Reply-To: <509998@nixpkgs.nixlore.dev>
References: <509998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509998/commits/3877984214deaefdff4cfd991c8bb58b3c33cf80
X-GitHub-Login: znd4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/te/television/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
index 40212e24475b..7330edf604c5 100644
--- a/pkgs/by-name/te/television/package.nix
+++ b/pkgs/by-name/te/television/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  installShellFiles,
   testers,
   television,
   nix-update-script,
@@ -20,6 +22,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   useFetchCargoVendor = true;
   cargoHash = "sha256-n417hrDLpBD7LhtHfqHPgr9N+gkdC9nw+iDnNRcTqQQ=";
 
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    HOME=$TMPDIR
+    installShellCompletion --cmd tv \
+      --bash <($out/bin/tv init bash) \
+      --fish <($out/bin/tv init fish) \
+      --zsh <($out/bin/tv init zsh)
+  '';
+
   passthru = {
     tests.version = testers.testVersion {
       package = television;
