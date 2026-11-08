From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flake-checker: fix build with sys lib
Date: Sun, 08 Nov 2026 16:19:55 +0000
Message-ID: <584990.patch.330030f95450@nixpkgs.nixlore.dev>
In-Reply-To: <584990@nixpkgs.nixlore.dev>
References: <584990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584990/commits/330030f95450638670347912ffbce5694effc09d
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flake-checker/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/fl/flake-checker/package.nix b/pkgs/by-name/fl/flake-checker/package.nix
index 4f3bf6dc5bc5..d4eb3195f39b 100644
--- a/pkgs/by-name/fl/flake-checker/package.nix
+++ b/pkgs/by-name/fl/flake-checker/package.nix
@@ -2,6 +2,8 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8iHYK8Pf1P4TlfCkFVMeco/sldzAU40jLfod1qcucPg=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ zstd ];
+
   meta = {
     description = "Health checks for your Nix flakes";
     homepage = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}";
