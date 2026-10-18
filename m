From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] robo: remove
Date: Sun, 18 Oct 2026 21:40:49 +0000
Message-ID: <575757.patch.e15004e3af91@nixpkgs.nixlore.dev>
In-Reply-To: <575757@nixpkgs.nixlore.dev>
References: <575757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575757/commits/e15004e3af910f52d08510448228e8c7fb23c537
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No maintenance in-tree, tags don't match releases anymore and it uses
php82.
---
 pkgs/by-name/ro/robo/package.nix | 34 --------------------------------
 pkgs/top-level/aliases.nix       |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/ro/robo/package.nix

diff --git a/pkgs/by-name/ro/robo/package.nix b/pkgs/by-name/ro/robo/package.nix
deleted file mode 100644
index 1a6135c6414f..000000000000
--- a/pkgs/by-name/ro/robo/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  php82,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-php82.buildComposerProject2 (finalAttrs: {
-  pname = "robo";
-  version = "5.1.1";
-
-  src = fetchFromGitHub {
-    owner = "consolidation";
-    repo = "robo";
-    tag = finalAttrs.version;
-    hash = "sha256-OYuP56KlS9onuYcy9xL0XrH9hqf/njwVUju1pDyRgKM=";
-  };
-
-  vendorHash = "sha256-rOFY9TymSw8MatAR/yCpKaj0LupuhaIkk7QAnaKQUZ4=";
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  meta = {
-    changelog = "https://github.com/consolidation/robo/blob/${finalAttrs.version}/CHANGELOG.md";
-    description = "Modern task runner for PHP";
-    homepage = "https://github.com/consolidation/robo";
-    license = lib.licenses.mit;
-    mainProgram = "robo";
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3a6b9f48b6b0..8100cdf521e4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2326,6 +2326,7 @@ mapAliases {
   rke2_1_33 = throw "'rke2_1_33' has been removed from nixpkgs as it has reached end of life"; # Added 2026-09-02
   rl_json = throw "'rl_json' has been renamed to/replaced by 'tclPackages.rl_json'"; # Converted to throw 2025-10-27
   roam-research = throw "'roam-research' has been removed from nixpkgs due to lack of maintenance"; # Added 2026-08-14
+  robo = throw "'robo' was removed due to lack of in-tree maintenance"; # Added 2026-10-18
   rockbox_utility = throw "'rockbox_utility' has been renamed to/replaced by 'rockbox-utility'"; # Converted to throw 2025-10-27
   rockcraft = throw "rockcraft was removed in Sep 25 following removal of LXD from nixpkgs"; # Added 2025-09-18
   rofi-emoji-wayland = throw "'rofi-emoji-wayland' has been merged into `rofi-emoji as 'rofi-wayland' has been merged into 'rofi'"; # Added 2025-09-06
