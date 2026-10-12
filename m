From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] mystery-house: init at 1.0
Date: Mon, 12 Oct 2026 17:08:26 +0000
Message-ID: <573278.patch.121b9564cdab@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/121b9564cdabba03c028882c6ef9b0c3dccc5746
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scummvm/games.nix | 15 +++++++++++++++
 pkgs/top-level/all-packages.nix   |  1 +
 2 files changed, 16 insertions(+)

diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
index bf33c526ddc5..0afb876112c4 100644
--- a/pkgs/by-name/sc/scummvm/games.nix
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -195,4 +195,19 @@ in
     ];
     files = [ "*.vga" ];
   };
+
+  mystery-house = generic {
+    plong = "Mystery House";
+    pshort = "mysteryhouse";
+    pcode = "hires1";
+    description = "Text adventure with Apple II graphics, the first Sierra On-Line game";
+    version = "1.0";
+    src = fetchurl {
+      url = "https://downloads.scummvm.org/frs/extras/Mystery%20House/MYSTHOUS.zip";
+      hash = "sha256-raQSIooUk5RImyjGx/nrqwcitS4Ecy/QqiKUlnPPo6A=";
+    };
+    sourceRoot = ".";
+    docs = [ ];
+    files = [ "MYSTHOUS.DSK" ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8ee95daaf6e..0ca8d3899cf1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9777,6 +9777,7 @@ with pkgs;
     dreamweb
     flight-of-the-amazon-queen
     lure-of-the-temptress
+    mystery-house
     ;
 
   sgt-puzzles-mobile = callPackage ../by-name/sg/sgt-puzzles/package.nix {
