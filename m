From: "James Alseth" <james@jalseth.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.libksysguard: drop unused qtwebengine and qtwebchannel
Date: Fri, 13 Nov 2026 03:53:15 +0000
Message-ID: <587498.patch.e349be530c0e@nixpkgs.nixlore.dev>
In-Reply-To: <587498@nixpkgs.nixlore.dev>
References: <587498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587498/commits/e349be530c0e1c9f72f4c6dbf073f686eb679f19
X-GitHub-Login: jalseth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These dependencies are not used. Built without them, the libraries,
plugins and binaries are identical apart from build-ID and output
path. The closure is reduced from 2.1 GB to 1.7 GB.

Signed-off-by: James Alseth <james@jalseth.me>
---
 pkgs/kde/plasma/libksysguard/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/kde/plasma/libksysguard/default.nix b/pkgs/kde/plasma/libksysguard/default.nix
index d3de2807802f..f1930e07fb45 100644
--- a/pkgs/kde/plasma/libksysguard/default.nix
+++ b/pkgs/kde/plasma/libksysguard/default.nix
@@ -1,7 +1,5 @@
 {
   mkKdeDerivation,
-  qtwebchannel,
-  qtwebengine,
   qttools,
   kitemmodels,
   kquickcharts,
@@ -17,8 +15,6 @@ mkKdeDerivation {
   ];
 
   extraBuildInputs = [
-    qtwebchannel
-    qtwebengine
     qttools
     libpcap
     libnl
