From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldash: drop due to lack of maintenance
Date: Mon, 31 Aug 2026 12:19:30 +0000
Message-ID: <558370.patch.3c6a41ae0197@nixpkgs.nixlore.dev>
In-Reply-To: <558370@nixpkgs.nixlore.dev>
References: <558370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558370/commits/3c6a41ae0197ed0f0e2e9f9cf14d461c685b41c5
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldash/package.nix | 31 -------------------------------
 pkgs/top-level/aliases.nix        |  1 +
 2 files changed, 1 insertion(+), 31 deletions(-)
 delete mode 100644 pkgs/by-name/ld/ldash/package.nix

diff --git a/pkgs/by-name/ld/ldash/package.nix b/pkgs/by-name/ld/ldash/package.nix
deleted file mode 100644
index 0fa58ceffdba..000000000000
--- a/pkgs/by-name/ld/ldash/package.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromCodeberg,
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "ldash";
-  version = "1.3.1";
-  __structuredAttrs = true;
-
-  src = fetchFromCodeberg {
-    owner = "md-weber";
-    repo = "ldash";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-ji1sgzDjJ8KVUVaKzhhCFBgIAAzRS2NQ7DTvJxb3PKA=";
-  };
-
-  cargoHash = "sha256-9/Dk3FQuSlUWPm4z3VadJl5FYtZ1gFY9mdZwiSXzzvc=";
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "This is a TUI for hledger to show a nice dashboard";
-    homepage = "https://codeberg.org/md-weber/ldash";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ matthewcroughan ];
-    mainProgram = "ldash";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 71e40dafdfb8..b0c674418d86 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1379,6 +1379,7 @@ mapAliases {
   layan-gtk-theme = throw "'layan-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   layan-kde = throw "'layan-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lazarus-qt = throw "'lazarus-qt' has been renamed to/replaced by 'lazarus-qt5'"; # Converted to throw 2025-10-27
+  ldash = throw "'ldash' has been removed due to lack of maintenance"; # Add 2026-10-26
   leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
   leafnode = throw "'leafnode' has been removed as it is unmaintained and depends on EOL library PCRE. Consider using leafnode1 instead"; # Added 2026-07-30
   ledger-agent = throw "ledger-agent has been removed because upstream dropped Ledger support"; # Added 2026-03-11
