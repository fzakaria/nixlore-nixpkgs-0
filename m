From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] graylog-6_1: remove
Date: Sat, 14 Mar 2026 16:47:07 +0000
Message-ID: <499866.patch.fdcd772cfc34@nixpkgs.nixlore.dev>
In-Reply-To: <499866@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866/commits/fdcd772cfc34a25271379dbfcdc8fb5fa0313bb3
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/graylog/6.1.nix | 13 -------------
 pkgs/top-level/aliases.nix      |  1 +
 pkgs/top-level/all-packages.nix |  2 --
 3 files changed, 1 insertion(+), 15 deletions(-)
 delete mode 100644 pkgs/tools/misc/graylog/6.1.nix

diff --git a/pkgs/tools/misc/graylog/6.1.nix b/pkgs/tools/misc/graylog/6.1.nix
deleted file mode 100644
index 7a7d688baff6..000000000000
--- a/pkgs/tools/misc/graylog/6.1.nix
+++ /dev/null
@@ -1,13 +0,0 @@
-{ callPackage, lib, ... }:
-let
-  buildGraylog = callPackage ./graylog.nix { };
-in
-buildGraylog {
-  version = "6.1.8";
-  hash = "sha256-omyV4BSY9SWDFyLcQCr0+LcjRecw9C1HtvsnCJrZX1U=";
-  maintainers = with lib.maintainers; [
-    bbenno
-    robertjakub
-  ];
-  license = lib.licenses.sspl;
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5e7e004a58fa..eea4f805f84b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -873,6 +873,7 @@ mapAliases {
   grafana_reporter = throw "'grafana_reporter' has been renamed to/replaced by 'grafana-reporter'"; # Converted to throw 2025-10-27
   graphite-kde-theme = throw "'graphite-kde-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   graylog-6_0 = throw "'graylog-6_0' is EOL"; # Added 2026-03-14
+  graylog-6_1 = throw "'graylog-6_1' is EOL"; # Added 2026-03-14
   gringo = throw "'gringo' has been renamed to/replaced by 'clingo'"; # Converted to throw 2025-10-27
   grub2_full = throw "'grub2_full' has been renamed to/replaced by 'grub2'"; # Converted to throw 2025-10-27
   grub4dos = throw "'grub4dos' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24c66c390843..c2f95e5fe97e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2508,10 +2508,8 @@ with pkgs;
 
   inherit
     ({
-      graylog-6_1 = callPackage ../tools/misc/graylog/6.1.nix { };
       graylog-6_3 = callPackage ../tools/misc/graylog/6.3.nix { };
     })
-    graylog-6_1
     graylog-6_3
     ;
 
