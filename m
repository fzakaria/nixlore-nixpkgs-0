From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6.qtvirtualkeyboard: cherry-pick r-b fixes
Date: Fri, 12 Dec 2025 11:27:18 +0000
Message-ID: <470124.patch.e3e085bfdcd5@nixpkgs.nixlore.dev>
In-Reply-To: <470124@nixpkgs.nixlore.dev>
References: <470124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470124/commits/e3e085bfdcd5a523c2736833ac0edfb2e4bdf78f
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already merged upstream, but 6.10.2 is some way off still.

Should fix #436698
---
 .../libraries/qt-6/modules/qtvirtualkeyboard.nix         | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
index 4c9f449f5a19..fe333c4ab623 100644
--- a/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtvirtualkeyboard.nix
@@ -5,6 +5,7 @@
   qtsvg,
   hunspell,
   pkg-config,
+  fetchpatch,
 }:
 
 qtModule {
@@ -16,4 +17,12 @@ qtModule {
     hunspell
   ];
   nativeBuildInputs = [ pkg-config ];
+  patches = [
+    # https://qt-project.atlassian.net/browse/QTBUG-137440
+    (fetchpatch {
+      name = "rb-link-core-into-styles.patch";
+      url = "https://github.com/qt/qtvirtualkeyboard/commit/0b1e8be8dd874e1fbacd0c30ed5be7342f6cd44d.patch";
+      hash = "sha256-Uk6EJOlkCRLUg1w3ljHaxV/dXEVWyUpP/ijoyjptbNc=";
+    })
+  ];
 }
