From: "Hannes" <h@nnes.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] lisette: 0.2.1 -> 0.11.1
Date: Wed, 02 Sep 2026 23:15:38 +0000
Message-ID: <559318.patch.ce22c7620fb6@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/ce22c7620fb6f51c07053c4d730edf2511b475bc
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lisette/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/lisette/package.nix b/pkgs/by-name/li/lisette/package.nix
index 35301cd29df5..ba014538b790 100644
--- a/pkgs/by-name/li/lisette/package.nix
+++ b/pkgs/by-name/li/lisette/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   versionCheckHook,
@@ -9,16 +10,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lisette";
-  version = "0.2.1";
+  version = "0.11.1";
 
   src = fetchFromGitHub {
     owner = "ivov";
     repo = "lisette";
     tag = "lisette-v${finalAttrs.version}";
-    hash = "sha256-dp78bOsAe3KkPI3Lz11zCoRdx60lc1OUWUp45JNoz7o=";
+    hash = "sha256-y4daDiPOf5egoAiE1y6vEZoZJfDLB2ywy7hOn75GS/Y=";
   };
 
-  cargoHash = "sha256-ZoGS2DlLeAhTTa0TZi8Jh7bVbWdat2p7oWciRY5KUcE=";
+  cargoHash = "sha256-ARONSRqGiLF9UC5rJIc6754km7tS+9WQUSMuedRB1Fg=";
+
+  # The e2e_learn test expects to find the `lis` binary in `target/debug/lis`
+  postPatch = ''
+    substituteInPlace tests/e2e_learn.rs --replace-fail \
+      'repo.join("target/debug/lis")' \
+      'repo.join("target/${stdenv.hostPlatform.rust.cargoShortTarget}/debug/lis")'
+  '';
 
   preCheck = ''
     export NO_COLOR=true
