From: "r4v3n6101" <raven6107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlottie: fix dylib install name on Darwin
Date: Mon, 14 Sep 2026 23:45:56 +0000
Message-ID: <563376.patch.1a4ad336e598@nixpkgs.nixlore.dev>
In-Reply-To: <563376@nixpkgs.nixlore.dev>
References: <563376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563376/commits/1a4ad336e598861a08b937434e767312e637e464
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlottie/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tl/tlottie/package.nix b/pkgs/by-name/tl/tlottie/package.nix
index a74dfa9d0ddb..de0e931d2dee 100644
--- a/pkgs/by-name/tl/tlottie/package.nix
+++ b/pkgs/by-name/tl/tlottie/package.nix
@@ -1,7 +1,9 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
+  fixDarwinDylibNames,
   nix-update-script,
 }:
 
@@ -22,6 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "c-api" ];
 
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
   checkFlags = [
     # called `Result::unwrap()` on an `Err` value: LimitExceeded(ParseMemory)
     "--skip=dos::renderer_rejects_generated_work_after_successful_parse"
