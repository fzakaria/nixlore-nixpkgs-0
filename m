From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budget-tracker-tui: add sqlite to inputs
Date: Mon, 09 Nov 2026 14:23:38 +0000
Message-ID: <585498.patch.793cf0a8d4fa@nixpkgs.nixlore.dev>
In-Reply-To: <585498@nixpkgs.nixlore.dev>
References: <585498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585498/commits/793cf0a8d4fa4d1d685518a181262036638e228d
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budget-tracker-tui/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
index e9331e2d3bab..a9be89a02088 100644
--- a/pkgs/by-name/bu/budget-tracker-tui/package.nix
+++ b/pkgs/by-name/bu/budget-tracker-tui/package.nix
@@ -3,6 +3,8 @@
   lib,
   nix-update-script,
   rustPlatform,
+  pkg-config,
+  sqlite,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "budget-tracker-tui";
@@ -18,6 +20,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
   cargoHash = "sha256-zWL9LH83iz/bgodo19Pfitiuqj5Q5M93AgMOFwRErxk=";
 
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    sqlite
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
