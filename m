From: "structix" <janek@schoff.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] handy: disable updater
Date: Fri, 16 Oct 2026 09:18:45 +0000
Message-ID: <574774.patch.4b54e4b73bdf@nixpkgs.nixlore.dev>
In-Reply-To: <574774@nixpkgs.nixlore.dev>
References: <574774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574774/commits/4b54e4b73bdfff14b74d8a1909c9275c05c1942d
X-GitHub-Login: STRUCTiX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handy/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
index 0ef3c933fec8..5b12aacceb53 100644
--- a/pkgs/by-name/ha/handy/package.nix
+++ b/pkgs/by-name/ha/handy/package.nix
@@ -95,6 +95,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # FoundationModels requires macros that are only shipped with Xcode. The 26.x SDK in Nixpkgs does not have them.
     substituteInPlace src-tauri/build.rs \
       --replace-fail 'has_foundation_models = framework_path.exists()' ' has_foundation_models = false'
+
+    # Disable the in-app updater
+    substituteInPlace src/components/update-checker/UpdateChecker.tsx \
+      --replace-fail 'settings?.update_checks_enabled ?? false' 'false'
   ''
   + lib.optionalString stdenv.hostPlatform.isLinux ''
     substituteInPlace "$cargoDepsCopy"/*/libappindicator-sys-*/src/lib.rs \
