From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] sfinx: init at 1.1
Date: Mon, 12 Oct 2026 17:08:28 +0000
Message-ID: <573278.patch.e4c41a2990ab@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/e4c41a2990abe6f10e13457a0b8ee91aa6ea2b9d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scummvm/games.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix   |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/by-name/sc/scummvm/games.nix b/pkgs/by-name/sc/scummvm/games.nix
index bfeabd8585b2..6c4d4ff53c0b 100644
--- a/pkgs/by-name/sc/scummvm/games.nix
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -237,4 +237,18 @@ in
       "IT"
     ];
   };
+
+  sfinx = generic rec {
+    plong = "Sfinx";
+    pshort = "sfinx";
+    pcode = "sfinx";
+    description = "Polish 2D point-and-click adventure game set in a fantasy kingdom";
+    version = "1.1";
+    src = fetchurl {
+      url = "https://downloads.scummvm.org/frs/extras/Sfinx/sfinx-en-v${version}.zip";
+      hash = "sha256-9RazCgRlJveMvJI9j5B9Jnq5ZMzZt3CvxyNQ6NRn7E0=";
+    };
+    docs = [ "license.txt" ];
+    files = [ "vol.*" ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c8e867bf2f1..3df8b6bc75b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9779,6 +9779,7 @@ with pkgs;
     lure-of-the-temptress
     mystery-house
     nippon-safes-inc
+    sfinx
     ;
 
   sgt-puzzles-mobile = callPackage ../by-name/sg/sgt-puzzles/package.nix {
