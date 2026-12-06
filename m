From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/53] krakatau2: regenerate Cargo.lock in updateScript
Date: Sun, 06 Dec 2026 03:37:25 +0000
Message-ID: <598188.patch.cebecc442ad7@nixpkgs.nixlore.dev>
In-Reply-To: <598188@nixpkgs.nixlore.dev>
References: <598188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598188/commits/cebecc442ad7d536bd34313a35d1288eed853d53
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kr/krakatau2/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/kr/krakatau2/package.nix b/pkgs/by-name/kr/krakatau2/package.nix
index 342f0086e014..f96c206753bb 100644
--- a/pkgs/by-name/kr/krakatau2/package.nix
+++ b/pkgs/by-name/kr/krakatau2/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 }:
 let
   src = fetchFromGitHub {
@@ -27,6 +28,13 @@ rustPlatform.buildRustPackage {
     ln -s ${./Cargo.lock} Cargo.lock
   '';
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version=branch"
+      "--generate-lockfile"
+    ];
+  };
+
   meta = {
     inherit (src.meta) homepage;
     description = "Java decompiler, assembler, and disassembler";
