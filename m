From: "Jennings Zhang" <dev@sl.jennin.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rates: drop
Date: Mon, 24 Aug 2026 15:28:24 +0000
Message-ID: <556110.patch.b8847e892dd2@nixpkgs.nixlore.dev>
In-Reply-To: <556110@nixpkgs.nixlore.dev>
References: <556110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556110/commits/b8847e892dd24858b57cde977d5b1cb325bafd8e
X-GitHub-Login: jennydaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rates/package.nix | 36 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/ra/rates/package.nix

diff --git a/pkgs/by-name/ra/rates/package.nix b/pkgs/by-name/ra/rates/package.nix
deleted file mode 100644
index c06769aeb4cd..000000000000
--- a/pkgs/by-name/ra/rates/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rates";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "lunush";
-    repo = "rates";
-    tag = finalAttrs.version;
-    hash = "sha256-zw2YLTrvqbGKR8Dg5W+kJTDKIfro+MNyjHXfZMXZhaw=";
-  };
-
-  cargoHash = "sha256-qfuCA1kAEbYIYI274lNrEKZNhltQP71CwtsjBr0REJs=";
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  doInstallCheck = true;
-
-  meta = {
-    description = "CLI tool that brings currency exchange rates right into your terminal";
-    homepage = "https://github.com/lunush/rates";
-    changelog = "https://github.com/lunush/rates/releases/tag/${finalAttrs.version}";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    maintainers = with lib.maintainers; [ fab ];
-    mainProgram = "rates";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c727ff8c2d88..baa82a776925 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2143,6 +2143,7 @@ mapAliases {
   rambox-pro = throw "'rambox-pro' has been renamed to/replaced by 'rambox'"; # Converted to throw 2025-10-27
   rapidjson-unstable = throw "'rapidjson-unstable' has been renamed to/replaced by 'rapidjson'"; # Converted to throw 2025-10-27
   rar2fs = throw "'rar2fs' has been removed as it is unmaintained, and depends on the unmaintained fuse2 library"; # Added 2026-05-19
+  rates = throw "'rates' has been removed as it was broken and unmaintained upstream"; # Added 2026-08-24
   raycast-beta = throw "'raycast-beta' has been removed because Raycast 2.0 is out of beta. Use 'raycast' instead."; # Added 2026-08-24
   react-static = throw "'react-static' has been removed due to lack of maintenance upstream"; # Added 2025-11-04
   recurseIntoAttrs = warnAlias "'recurseIntoAttrs' has been removed from pkgs, use `lib.recurseIntoAttrs` instead" lib.recurseIntoAttrs; # Added 2025-10-30
