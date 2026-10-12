From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] nippon-safes-inc: init at 1.0
Date: Mon, 12 Oct 2026 17:08:27 +0000
Message-ID: <573278.patch.acd7fbca9fdd@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/acd7fbca9fddc17647e43010890538bb9bdfe70f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scummvm/games.nix | 27 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix   |  1 +
 2 files changed, 28 insertions(+)

diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
index 0afb876112c4..bfeabd8585b2 100644
--- a/pkgs/by-name/sc/scummvm/games.nix
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -210,4 +210,31 @@ in
     docs = [ ];
     files = [ "MYSTHOUS.DSK" ];
   };
+
+  nippon-safes-inc = generic rec {
+    plong = "Nippon Safes Inc";
+    pshort = "nippon";
+    pcode = "nippon";
+    description = "Comedy point-and-click adventure game set in a futuristic Japan";
+    version = "1.0";
+    src = fetchurl {
+      url = "https://downloads.scummvm.org/frs/extras/Nippon%20Safes/nippon-${version}.zip";
+      hash = "sha256-U+fixgBl5K7RkxabvNz9ERP6aNPv4cgkC6BzwOINYT8=";
+    };
+    sourceRoot = ".";
+    docs = [
+      "README"
+      "readme.txt"
+    ];
+    files = [
+      "*.CNV"
+      "*.MID"
+      "*.TAB"
+      "DISK*"
+      "EN"
+      "FR"
+      "GE"
+      "IT"
+    ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0ca8d3899cf1..2c8e867bf2f1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9778,6 +9778,7 @@ with pkgs;
     flight-of-the-amazon-queen
     lure-of-the-temptress
     mystery-house
+    nippon-safes-inc
     ;
 
   sgt-puzzles-mobile = callPackage ../by-name/sg/sgt-puzzles/package.nix {
