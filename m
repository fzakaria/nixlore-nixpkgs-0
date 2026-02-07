From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] doctave: drop
Date: Sat, 07 Feb 2026 12:36:05 +0000
Message-ID: <487943.patch.ca99ac1ee3dc@nixpkgs.nixlore.dev>
In-Reply-To: <487943@nixpkgs.nixlore.dev>
References: <487943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487943/commits/ca99ac1ee3dc6e4786773f880e0232bb964d2499
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/doctave/package.nix | 28 ----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/do/doctave/package.nix

diff --git a/pkgs/by-name/do/doctave/package.nix b/pkgs/by-name/do/doctave/package.nix
deleted file mode 100644
index 5c92b889e3ce..000000000000
--- a/pkgs/by-name/do/doctave/package.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "doctave";
-  version = "0.4.2";
-
-  src = fetchFromGitHub {
-    owner = "doctave";
-    repo = "doctave";
-    rev = finalAttrs.version;
-    hash = "sha256-8mGSFQozyLoGua9mwyqfDcYNMtbeWp9Phb0vaje+AJ0=";
-  };
-
-  cargoHash = "sha256-3gyYls1+5eVM3eLlFNmULvIbc5VgoWpfnpO4nmoDMAI=";
-
-  meta = {
-    description = "Batteries-included developer documentation site generator";
-    homepage = "https://github.com/doctave/doctave";
-    changelog = "https://github.com/doctave/doctave/blob/${finalAttrs.version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-    mainProgram = "doctave";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 799908d96917..8ce4a6270ed4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -593,6 +593,7 @@ mapAliases {
   docker_26 = throw "'docker_26' has been removed because it has been unmaintained since February 2025. Use docker_28 or newer instead."; # Added 2025-06-21
   docker_27 = throw "'docker_27' has been removed because it has been unmaintained since May 2025. Use docker_28 or newer instead."; # Added 2025-06-15
   dockerfile-language-server-nodejs = warnAlias "'dockerfile-language-server-nodejs' has been renamed to 'dockerfile-language-server'" dockerfile-language-server; # Added 2025-09-12
+  doctave = throw "'doctave' has been removed as it has been unmaintained upstream since April 2022"; # Added 2026-02-07
   docui = throw "'docui' has removed as it was deprecated and archived upstream. Consider using lazydocker instead"; # Added 2026-01-16
   dogdns = throw "'dogdns' has been removed as it is unmaintained upstream and vendors insecure dependencies. Consider switching to 'doggo', a similar tool."; # Added 2025-12-31
   dolphin-emu-beta = throw "'dolphin-emu-beta' has been renamed to/replaced by 'dolphin-emu'"; # Converted to throw 2025-10-27
