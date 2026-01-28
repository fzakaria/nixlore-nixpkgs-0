From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] rumdl: fix cargoTestFlags/cargoBuildFlags for structuredAttrs
Date: Wed, 28 Jan 2026 11:18:53 +0000
Message-ID: <484699.patch.a6183f3cd30c@nixpkgs.nixlore.dev>
In-Reply-To: <484699@nixpkgs.nixlore.dev>
References: <484699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484699/commits/a6183f3cd30c6bf0f5ae0c4f384a6394b2d1e317
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rumdl/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 1449a2fc2e5f..ea8c176ef06f 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -32,7 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoTestFlags = [
     # Prefer the "smoke" profile over "ci" to exclude flaky tests: https://github.com/rvben/rumdl/pull/341
-    "--profile smoke"
+    "--profile"
+    "smoke"
   ];
 
   doInstallCheck = true;
