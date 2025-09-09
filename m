From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] transmission: convert warning to throw
Date: Tue, 09 Sep 2025 15:45:03 +0000
Message-ID: <441492.patch.bc4781743e71@nixpkgs.nixlore.dev>
In-Reply-To: <441492@nixpkgs.nixlore.dev>
References: <441492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441492/commits/bc4781743e718448a8222e637070cf58deba0ada
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix               | 22 ----------------------
 pkgs/top-level/aliases/drop-in-27.05.nix |  4 ++++
 2 files changed, 4 insertions(+), 22 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index dbe6d4124f56..f5956bb910df 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -29,18 +29,6 @@ let
     else
       alias;
 
-  transmission3Warning =
-    {
-      prefix ? "",
-      suffix ? "",
-    }:
-    let
-      p = "${prefix}transmission${suffix}";
-      p3 = "${prefix}transmission_3${suffix}";
-      p4 = "${prefix}transmission_4${suffix}";
-    in
-    "${p} has been renamed to ${p3} since ${p4} is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)";
-
   deprecatedPlasma5Packages = {
     inherit (plasma5Packages)
       akonadi
@@ -1079,16 +1067,6 @@ in
   tomcat_connectors = apacheHttpdPackages.mod_jk; # Added 2024-06-07
   tooling-language-server = deputy; # Added 2025-06-22
   tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
-  transmission = lib.warnOnInstantiate (transmission3Warning { }) transmission_3; # Added 2024-06-10
-  transmission-gtk = lib.warnOnInstantiate (transmission3Warning {
-    suffix = "-gtk";
-  }) transmission_3-gtk; # Added 2024-06-10
-  transmission-qt = lib.warnOnInstantiate (transmission3Warning {
-    suffix = "-qt";
-  }) transmission_3-qt; # Added 2024-06-10
-  libtransmission = lib.warnOnInstantiate (transmission3Warning {
-    prefix = "lib";
-  }) libtransmission_3; # Added 2024-06-10
   LPCNet = lpcnet; # Added 2025-05-05
   transfig = fig2dev; # Added 2022-02-15
   transifex-client = transifex-cli; # Added 2023-12-29
diff --git a/pkgs/top-level/aliases/drop-in-27.05.nix b/pkgs/top-level/aliases/drop-in-27.05.nix
index 16029c72d2b2..5eea07a2ab48 100644
--- a/pkgs/top-level/aliases/drop-in-27.05.nix
+++ b/pkgs/top-level/aliases/drop-in-27.05.nix
@@ -175,6 +175,7 @@
   libpromhttp = throw "'libpromhttp' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-16
   libquotient = throw "'libquotient' for qt5 was removed as upstream removed qt5 support. Consider explicitly upgrading to qt6 'libquotient'"; # Converted to throw 2025-07-04
   libsoup = throw "‘libsoup’ has been renamed to ‘libsoup_2_4’"; # Added 2024-12-02
+  libtransmission = throw "libtransmission has been renamed to libtransmission_3 since libtransmission_4 is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2024-06-10
   ligo = throw "ligo has been removed from nixpkgs for lack of maintainance"; # Added 2025-06-03
   lima-bin = throw "lima-bin has been replaced by lima"; # Added 2025-05-13
   littlenavmap = throw "littlenavmap has been removed as it depends on KDE Gear 5, which has reached EOL"; # Added 2025-08-20
@@ -309,6 +310,9 @@
   texinfo4 = throw "'texinfo4' has been removed in favor of the latest version"; # Added 2025-06-08
   tracker = throw "tracker has been renamed to tinysparql"; # Added 2024-09-30
   tracker-miners = throw "tracker-miners has been renamed to localsearch"; # Added 2024-09-30
+  transmission = throw "transmission has been renamed to transmission_3 since transmission_4 is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2024-06-10
+  transmission-gtk = throw "transmission-gtk has been renamed to transmission_3-gtk since transmission_4-gtk is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2024-06-10
+  transmission-qt = throw "transmission-qt has been renamed to transmission_3-qt since transmission_4-qt is also available. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2024-06-10
   treefmt2 = throw "treefmt2 has been renamed to treefmt"; # 2025-03-06
   trojita = throw "'trojita' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
   uae = throw "'uae' has been removed due to lack of upstream maintenance. Consider using 'fsuae' instead."; # Added 2025-06-11
