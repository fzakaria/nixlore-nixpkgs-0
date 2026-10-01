From: "Mike Purvis" <mike.purvis@simberobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] g2o: fix build with fmt 12
Date: Thu, 01 Oct 2026 12:17:28 +0000
Message-ID: <569004.patch.a8ac64f2bddd@nixpkgs.nixlore.dev>
In-Reply-To: <569004@nixpkgs.nixlore.dev>
References: <569004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569004/commits/a8ac64f2bddd9765c8204492f344a7cc91cf6618
X-GitHub-Login: mikepurvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/g2/g2o/package.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/g2/g2o/package.nix b/pkgs/by-name/g2/g2o/package.nix
index 96a67570f191..6b214c3ac681 100644
--- a/pkgs/by-name/g2/g2o/package.nix
+++ b/pkgs/by-name/g2/g2o/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   eigen,
   suitesparse,
@@ -23,8 +24,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-MW1IO1P2e3KgurOW5ZfHlxK0m5sF0JhdLmvQNEHWEtI=";
   };
 
-  # Removes a reference to gcc that is only used in a debug message
-  patches = [ ./remove-compiler-reference.patch ];
+  patches = [
+    # Removes a reference to gcc that is only used in a debug message
+    ./remove-compiler-reference.patch
+    # Fix format string argument mismatch rejected at compile time by fmt 12
+    (fetchpatch {
+      url = "https://github.com/RainerKuemmerle/g2o/commit/18b1894778a7a758a8fb1d4db49f45661ea4ea38.patch";
+      hash = "sha256-sS9dYNB1RCTLVc5dnO/fDpcUD2i3ag8Gl/nDwUP43yw=";
+    })
+  ];
 
   outputs = [
     "out"
