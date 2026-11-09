From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lisette: 0.11.1 -> 0.12.5
Date: Mon, 09 Nov 2026 21:22:12 +0000
Message-ID: <585697.patch.e1c7e23dda28@nixpkgs.nixlore.dev>
In-Reply-To: <585697@nixpkgs.nixlore.dev>
References: <585697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585697/commits/e1c7e23dda289bcaf4f31ee5c4e54dc0b79daddd
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lisette/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/lisette/package.nix b/pkgs/by-name/li/lisette/package.nix
index ba014538b790..dda588ad61d0 100644
--- a/pkgs/by-name/li/lisette/package.nix
+++ b/pkgs/by-name/li/lisette/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
@@ -10,23 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lisette";
-  version = "0.11.1";
+  version = "0.12.5";
 
   src = fetchFromGitHub {
     owner = "ivov";
     repo = "lisette";
     tag = "lisette-v${finalAttrs.version}";
-    hash = "sha256-y4daDiPOf5egoAiE1y6vEZoZJfDLB2ywy7hOn75GS/Y=";
+    hash = "sha256-r8ngJKIvpGHG9ubHFIzMSdzgSvoYF8PO/aVrDveeq2Y=";
   };
 
-  cargoHash = "sha256-ARONSRqGiLF9UC5rJIc6754km7tS+9WQUSMuedRB1Fg=";
-
-  # The e2e_learn test expects to find the `lis` binary in `target/debug/lis`
-  postPatch = ''
-    substituteInPlace tests/e2e_learn.rs --replace-fail \
-      'repo.join("target/debug/lis")' \
-      'repo.join("target/${stdenv.hostPlatform.rust.cargoShortTarget}/debug/lis")'
-  '';
+  cargoHash = "sha256-hwKaRHzJ56jhrLji24o6RSNw6+nHIBxKCdySqgL5MCU=";
 
   preCheck = ''
     export NO_COLOR=true
