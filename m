From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] soltys: init at 1.0
Date: Mon, 12 Oct 2026 17:08:29 +0000
Message-ID: <573278.patch.e932059e2664@nixpkgs.nixlore.dev>
In-Reply-To: <573278@nixpkgs.nixlore.dev>
References: <573278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573278/commits/e932059e2664816408ca8d74aaf54b213dcaa365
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
index 6c4d4ff53c0b..78e790bbadf6 100644
--- a/pkgs/by-name/sc/scummvm/games.nix
+++ b/pkgs/by-name/sc/scummvm/games.nix
@@ -251,4 +251,19 @@ in
     docs = [ "license.txt" ];
     files = [ "vol.*" ];
   };
+
+  soltys = generic rec {
+    plong = "Soltys";
+    pshort = "soltys";
+    pcode = "soltys";
+    description = "Polish 2D point-and-click adventure game about a village mayor";
+    version = "1.0";
+    src = fetchurl {
+      url = "https://downloads.scummvm.org/frs/extras/Soltys/soltys-en-v${version}.zip";
+      hash = "sha256-h7ieZUuKW46+NCy0xcYEmrmkOl77R02cSbr7d9zOSPY=";
+    };
+    sourceRoot = ".";
+    docs = [ "license.txt" ];
+    files = [ "vol.*" ];
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3df8b6bc75b5..e74db141f445 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9780,6 +9780,7 @@ with pkgs;
     mystery-house
     nippon-safes-inc
     sfinx
+    soltys
     ;
 
   sgt-puzzles-mobile = callPackage ../by-name/sg/sgt-puzzles/package.nix {
