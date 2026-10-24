From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btrfs-heatmap: wrap script into ELF launcher for security.wrappers
Date: Sat, 24 Oct 2026 14:35:51 +0000
Message-ID: <578337.patch.92d44a54bfd2@nixpkgs.nixlore.dev>
In-Reply-To: <578337@nixpkgs.nixlore.dev>
References: <578337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578337/commits/92d44a54bfd2fb734f6df29945dcc3f8590dd99e
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/btrfs-heatmap/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bt/btrfs-heatmap/package.nix b/pkgs/by-name/bt/btrfs-heatmap/package.nix
index ed564093f822..81570e91f152 100644
--- a/pkgs/by-name/bt/btrfs-heatmap/package.nix
+++ b/pkgs/by-name/bt/btrfs-heatmap/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   python3,
   installShellFiles,
+  makeBinaryWrapper,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -21,6 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     python3.pkgs.wrapPython
     installShellFiles
+    makeBinaryWrapper
   ];
 
   outputs = [
@@ -31,11 +34,11 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
-    install -Dm 0755 btrfs-heatmap $out/sbin/btrfs-heatmap
+    install -Dm 0755 btrfs-heatmap $out/libexec/btrfs-heatmap
     installManPage man/btrfs-heatmap.1
 
     buildPythonPath ${python3.pkgs.btrfs}
-    patchPythonScript $out/sbin/btrfs-heatmap
+    patchPythonScript $out/libexec/btrfs-heatmap
 
     runHook postInstall
   '';
@@ -44,6 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   enableParallelBuilding = true;
 
+  postFixup = ''
+    makeBinaryWrapper $out/libexec/btrfs-heatmap $out/bin/btrfs-heatmap
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Visualize the layout of a mounted btrfs";
     mainProgram = "btrfs-heatmap";
