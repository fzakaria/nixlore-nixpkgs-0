From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pidginPackages.pidgin-msn-pecan: drop
Date: Wed, 17 Sep 2025 06:14:48 +0000
Message-ID: <443669.patch.30622111383c@nixpkgs.nixlore.dev>
In-Reply-To: <443669@nixpkgs.nixlore.dev>
References: <443669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443669/commits/30622111383cd870ae5eccc948aac5e84e845034
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pidgin/pidgin-plugins/default.nix         |  3 +-
 .../pidgin-plugins/msn-pecan/default.nix      | 30 -------------------
 pkgs/top-level/aliases.nix                    |  2 +-
 3 files changed, 2 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/msn-pecan/default.nix

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
index fe0696361e2e..d1e934dde494 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/default.nix
@@ -26,8 +26,6 @@ lib.makeScope newScope (
       texLive = texliveBasic;
     };
 
-    pidgin-msn-pecan = callPackage ./msn-pecan { };
-
     pidgin-mra = callPackage ./pidgin-mra { };
 
     pidgin-carbons = callPackage ./carbons { };
@@ -69,5 +67,6 @@ lib.makeScope newScope (
     purple-matrix = throw "'pidginPackages.purple-matrix' has been unmaintained since April 2022, so it was removed.";
     pidgin-skypeweb = throw "'pidginPackages.pidgin-skypeweb' has been removed since Skype was shut down in May 2025.";
     purple-hangouts = throw "'pidginPackages.purple-hangouts' has been removed as Hangouts Classic is obsolete and migrated to Google Chat.";
+    pidgin-msn-pecan = throw "'pidginPackages.pidgin-msn-pecan' has been removed as it's unmaintained upstream and doesn't work with escargot";
   }
 )
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/msn-pecan/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/msn-pecan/default.nix
deleted file mode 100644
index 1d50370c4be7..000000000000
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/msn-pecan/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pidgin,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "pidgin-msn-pecan";
-  version = "0.1.4";
-  src = fetchFromGitHub {
-    owner = "felipec";
-    repo = "msn-pecan";
-    rev = "v${version}";
-    sha256 = "0133rpiy4ik6rx9qn8m38vp7w505hnycggr53g3a2hfpk5xj03zh";
-  };
-
-  meta = {
-    description = "Alternative MSN protocol plug-in for Pidgin IM";
-    homepage = "https://github.com/felipec/msn-pecan";
-    platforms = lib.platforms.linux;
-  };
-
-  makeFlags = [
-    "PURPLE_LIBDIR=${placeholder "out"}/lib"
-    "PURPLE_DATADIR=${placeholder "out"}/share/data"
-  ];
-
-  buildInputs = [ pidgin ];
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index beea5c3f21a3..53624b8c8c73 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1968,6 +1968,7 @@ mapAliases {
   phlare = throw "'phlare' has been removed as the upstream project was archived."; # Added 2025-03-27
   picom-next = picom; # Added 2024-02-13
   pict-rs_0_3 = throw "pict-rs_0_3 has been removed, as it was an outdated version and no longer compiled"; # Added 2024-08-20
+  pidgin-msn-pecan = throw "'pidgin-msn-pecan' has been removed as it's unmaintained upstream and doesn't work with escargot"; # Added 2025-09-17
   pidgin-skypeweb = throw "'pidgin-skypeweb' has been removed since Skype was shut down in May 2025"; # Added 2025-09-15
   pilipalax = throw "'pilipalax' has been removed from nixpkgs due to it not being maintained"; # Added 2025-07-25
   pio = throw "pio has been removed due to lack of upstream maintenance"; # Added 2025-01-25
@@ -2752,7 +2753,6 @@ mapAliases {
   inherit (pidginPackages)
     pidgin-indicator
     pidgin-latex
-    pidgin-msn-pecan
     pidgin-mra
     pidgin-carbons
     pidgin-xmpp-receipts
