From: "Zachary Arnaise" <121795280+zacharyarnaise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tilt: add nix-update script
Date: Tue, 22 Sep 2026 10:19:26 +0000
Message-ID: <565806.patch.7b6b2887a523@nixpkgs.nixlore.dev>
In-Reply-To: <565806@nixpkgs.nixlore.dev>
References: <565806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565806/commits/7b6b2887a523be9ee9cab9271db98280ac2dbcdc
X-GitHub-Login: zacharyarnaise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tilt/binary.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ti/tilt/binary.nix b/pkgs/by-name/ti/tilt/binary.nix
index e0db9c04765c..f8b21189df3e 100644
--- a/pkgs/by-name/ti/tilt/binary.nix
+++ b/pkgs/by-name/ti/tilt/binary.nix
@@ -6,6 +6,8 @@
   tilt-assets,
   stdenv,
   installShellFiles,
+  nix-update,
+  writeShellScript,
 }:
 
 buildGoModule rec {
@@ -37,6 +39,15 @@ buildGoModule rec {
     cp -r ${tilt-assets}/* pkg/assets/build/
   '';
 
+  passthru = {
+    inherit tilt-assets;
+    updateScript = writeShellScript "update-tilt" ''
+      set -euo pipefail
+      ${lib.getExe nix-update} "$@" --override-filename pkgs/by-name/ti/tilt/package.nix tilt
+      ${lib.getExe nix-update} --version=skip --no-src tilt.tilt-assets
+    '';
+  };
+
   meta = {
     description = "Local development tool to manage your developer instance when your team deploys to Kubernetes in production";
     mainProgram = "tilt";
