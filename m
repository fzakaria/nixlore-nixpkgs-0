From: =?utf-8?q?Bastian_K=C3=B6cher?= <info@kchr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.plasma-workspace: Integrate upstream patch to fix compile time race condition
Date: Wed, 11 Mar 2026 14:40:13 +0000
Message-ID: <498895.patch.c9c55194892d@nixpkgs.nixlore.dev>
In-Reply-To: <498895@nixpkgs.nixlore.dev>
References: <498895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498895/commits/c9c55194892ddc00ab7c26cc176dad2adecddcfb
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/plasma/plasma-workspace/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index e3a707499c40..d32010964437 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -23,6 +23,7 @@
   qttools,
   qqc2-breeze-style,
   gpsd,
+  fetchpatch,
 }:
 mkKdeDerivation {
   pname = "plasma-workspace";
@@ -37,6 +38,12 @@ mkKdeDerivation {
       # @QtBinariesDir@ only appears in the *removed* lines of the diff
       QtBinariesDir = null;
     })
+    # https://invent.kde.org/plasma/plasma-workspace/-/merge_requests/6372
+    (fetchpatch {
+      name = "mr6372-osd-wayland-race.patch";
+      url = "https://invent.kde.org/plasma/plasma-workspace/-/commit/9114115f5af2594de64477e38e8762ff8dddbbd7.patch";
+      hash = "sha256-QNCqHUaRro9Zdy2QFL1vhlD58Yx0y//cUOfsLgIxNBI=";
+    })
   ];
 
   postInstall = ''
