From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ostinato: move all args out of top-level
Date: Fri, 26 Jun 2026 17:21:24 +0000
Message-ID: <535747.patch.8ec469328280@nixpkgs.nixlore.dev>
In-Reply-To: <535747@nixpkgs.nixlore.dev>
References: <535747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535747/commits/8ec46932828001c7a9ad548a2e14cd40603bd5dd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 pkgs/applications/networking/ostinato/default.nix | 6 ++++--
 pkgs/top-level/all-packages.nix                   | 4 +---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/ostinato/default.nix b/pkgs/applications/networking/ostinato/default.nix
index 09001da1999b..a921d13a83fe 100644
--- a/pkgs/applications/networking/ostinato/default.nix
+++ b/pkgs/applications/networking/ostinato/default.nix
@@ -9,7 +9,7 @@
   makeDesktopItem,
   qtbase,
   qtscript,
-  protobuf,
+  protobuf_21,
   libpcap,
   wireshark,
   gzip,
@@ -17,7 +17,9 @@
   gawk,
   libnl,
 }:
-
+let
+  protobuf = protobuf_21;
+in
 stdenv.mkDerivation rec {
   pname = "ostinato";
   version = "1.3.0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4bb26534613f..23e7642ec1c7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9198,9 +9198,7 @@ with pkgs;
 
   ninja_1_11 = callPackage ../by-name/ni/ninja/package.nix { ninjaRelease = "1.11"; };
 
-  ostinato = libsForQt5.callPackage ../applications/networking/ostinato {
-    protobuf = protobuf_21;
-  };
+  ostinato = libsForQt5.callPackage ../applications/networking/ostinato { };
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
