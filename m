From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hvt: 0.2.0 -> 0.2.1
Date: Sun, 22 Nov 2026 22:58:24 +0000
Message-ID: <591896.patch.5de251b460fb@nixpkgs.nixlore.dev>
In-Reply-To: <591896@nixpkgs.nixlore.dev>
References: <591896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591896/commits/5de251b460fb312f309147ad5d091dfde1d01ac5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/affolter-engineering/hvt/releases/tag/0.2.1
---
 pkgs/by-name/hv/hvt/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/hv/hvt/package.nix b/pkgs/by-name/hv/hvt/package.nix
index b0d7c1cda90b..3f13c02de967 100644
--- a/pkgs/by-name/hv/hvt/package.nix
+++ b/pkgs/by-name/hv/hvt/package.nix
@@ -1,24 +1,31 @@
 {
   lib,
-  rustPlatform,
+  aws-lc,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
+  rustPlatform,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hvt";
-  version = "0.2.0";
+  version = "0.2.1";
+
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "affolter-engineering";
     repo = "hvt";
     tag = finalAttrs.version;
-    hash = "sha256-CIPxM1cdUpb8KyKj3DpM/bGpZmRH7b2xwEOTt5/623g=";
+    hash = "sha256-v2OKuUxl8bAM1CuFUw67ZPS4hjNmYxBJOB0vP7+mTlk=";
   };
 
-  cargoHash = "sha256-tPcE6DbnXcZ2mS8czfVRFQ6OaRyeju925zagOP0ytQM=";
+  cargoHash = "sha256-dXFeeJuIZX/FKQgB99n4e8Rh4UavlTh8BjGWJ8DQRVw=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
