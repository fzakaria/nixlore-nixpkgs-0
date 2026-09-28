From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] diego: add aws-lc
Date: Mon, 28 Sep 2026 06:09:41 +0000
Message-ID: <567749.patch.f29384e910cf@nixpkgs.nixlore.dev>
In-Reply-To: <567749@nixpkgs.nixlore.dev>
References: <567749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567749/commits/f29384e910cf5a31133580ae3846c61c17f69482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diego/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diego/package.nix b/pkgs/by-name/di/diego/package.nix
index 6913f572f366..b95fd6f1a5c0 100644
--- a/pkgs/by-name/di/diego/package.nix
+++ b/pkgs/by-name/di/diego/package.nix
@@ -1,14 +1,18 @@
 {
   lib,
-  rustPlatform,
+  aws-lc,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
+  rustPlatform,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diego";
   version = "0.24.0";
+
   __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "kent-tokyo";
@@ -19,9 +23,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ODikAKNgZFthhMdPH5Os/SKFY3BGUhYjvVjSm/tx4/A=";
 
-  passthru.updateScript = nix-update-script { };
+  nativeBuildInputs = [ pkg-config ];
 
-  __darwinAllowLocalNetworking = true;
+  buildInputs = [ aws-lc ];
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Active Directory security diagnostics";
