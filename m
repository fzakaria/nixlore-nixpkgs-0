From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pnpm_9: drop
Date: Sun, 02 Aug 2026 17:04:17 +0000
Message-ID: <548482.patch.3e218cf83583@nixpkgs.nixlore.dev>
In-Reply-To: <548482@nixpkgs.nixlore.dev>
References: <548482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548482/commits/3e218cf835834372bd0899c52c3b9c9a2b9a265c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pnpm/default.nix | 16 ----------------
 pkgs/top-level/aliases.nix              |  1 +
 pkgs/top-level/all-packages.nix         |  1 -
 3 files changed, 1 insertion(+), 17 deletions(-)

diff --git a/pkgs/development/tools/pnpm/default.nix b/pkgs/development/tools/pnpm/default.nix
index fecefeac7a6b..9eaf31b34fc8 100644
--- a/pkgs/development/tools/pnpm/default.nix
+++ b/pkgs/development/tools/pnpm/default.nix
@@ -6,22 +6,6 @@ let
   inherit (lib) mapAttrs' nameValuePair;
 
   variants = {
-    "9" = {
-      version = "9.15.9";
-      hash = "sha256-z4anrXZEBjldQoam0J1zBxFyCsxtk+nc6ax6xNxKKKc=";
-      knownVulnerabilities = [
-        "CVE-2026-48995"
-        "CVE-2026-50014"
-        "CVE-2026-50015"
-        "CVE-2026-50016"
-        "CVE-2026-50017"
-        "CVE-2026-50573"
-        "CVE-2026-55699"
-        "CVE-2026-59194"
-        "CVE-2026-59195"
-        "CVE-2026-59196"
-      ];
-    };
     # 10.29.3 made a breaking change: https://github.com/pnpm/pnpm/issues/10601.
     # Pnpm packages that depend on electron builder must be upgraded to 26.8.2 or newer
     # otherwise a runtime error will occur when launching the application.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 175f952d6d50..346dc34246ec 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1943,6 +1943,7 @@ mapAliases {
   plv8 = throw "'plv8' has been removed. Use 'postgresqlPackages.plv8' instead."; # Added 2025-07-19
   pn = throw "'pn' has been removed as upstream was archived in 2020"; # Added 2025-10-17
   pnpm_8 = throw "'pnpm_8' has been removed as it hasn't been updated since 2024. Please use 'pnpm'"; # Added 2026-07-07
+  pnpm_9 = throw "'pnpm_9' was removed because it reached EOL on 2026-04-30"; # added 2026-08-03
   poac = throw "'poac' has been renamed to/replaced by 'cabinpkg'"; # Converted to throw 2025-10-27
   pocket-updater-utility = throw "'pocket-updater-utility' has been renamed to/replaced by 'pupdate'"; # Converted to throw 2025-10-27
   podofo010 = throw "'podofo010' has been renamed to 'podofo0'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc29768336c4..f6f9a546b9c8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2779,7 +2779,6 @@ with pkgs;
   tdarr-node = tdarrPackages.node;
 
   inherit (callPackage ../development/tools/pnpm { })
-    pnpm_9
     pnpm_10_29_2
     pnpm_10_34_0
     pnpm_10
