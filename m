From: "Chloe A" <chloe@sapphic.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chiri: 0.8.0 -> 0.8.1
Date: Thu, 14 May 2026 04:05:40 +0000
Message-ID: <520000.patch.5b82a03445b7@nixpkgs.nixlore.dev>
In-Reply-To: <520000@nixpkgs.nixlore.dev>
References: <520000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520000/commits/5b82a03445b7aad96b791d5f8634538428c39313
X-GitHub-Login: SapphoSys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chiri/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chiri/package.nix b/pkgs/by-name/ch/chiri/package.nix
index 335ab3719767..1df853160376 100644
--- a/pkgs/by-name/ch/chiri/package.nix
+++ b/pkgs/by-name/ch/chiri/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   rustPlatform,
   fetchFromGitHub,
+  nix-update-script,
 
   # build tools
   cargo-tauri,
@@ -23,21 +24,21 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "chiri";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "SapphoSys";
     repo = "chiri";
     tag = "app-v${finalAttrs.version}";
-    hash = "sha256-VrENUwkItT+8C7JowoEfqjIX4RhThTm+4hntdm9ifVk=";
+    hash = "sha256-45a1mmh8dxrWw+UQzJcbPAujFjCYC4ovsGhdAn39LkI=";
   };
 
-  cargoHash = "sha256-2CDwuZiE4b5cBUPZs8l4pf9/FyvtSpRwNwQZ5gp85zc=";
+  cargoHash = "sha256-TLYiCdkF/uX3uIVwplI7L1b7Ta5LTRdKqFlmnvCxFFc=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
-    hash = "sha256-z2AMfMYNEK4pmjlE5YXn1DRCGyIcOO0EWCFlhXSxwrU=";
+    hash = "sha256-jDSljbGzEGDl0PsnjdmyhIGXX4fUPVeCndv5pUm/utE=";
     fetcherVersion = 3;
   };
 
@@ -95,6 +96,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = false;
 
+  passthru.updateScript = nix-update-script;
+
   meta = {
     description = "Cross-platform CalDAV task management app";
     homepage = "https://github.com/SapphoSys/chiri";
