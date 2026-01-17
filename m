From: "lonnetkirisame" <szfsy06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] kdeconnect-kde: replace hardcoded CMake flag with cmakeFeature for better compatibility
Date: Sat, 17 Jan 2026 13:11:05 +0000
Message-ID: <481022.patch.cbc9766a69bd@nixpkgs.nixlore.dev>
In-Reply-To: <481022@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022/commits/cbc9766a69bd912b1fbb27f2e90dc29f045e1ceb
X-GitHub-Login: KirisameLonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/kdeconnect-kde/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/kdeconnect-kde/default.nix b/pkgs/kde/gear/kdeconnect-kde/default.nix
index b87355827aaa..92ed61d9245a 100644
--- a/pkgs/kde/gear/kdeconnect-kde/default.nix
+++ b/pkgs/kde/gear/kdeconnect-kde/default.nix
@@ -50,7 +50,7 @@ mkKdeDerivation {
   ];
 
   extraCmakeFlags = lib.optionals stdenv.hostPlatform.isLinux [
-    "-DQtWaylandScanner_EXECUTABLE=${qtbase}/libexec/qtwaylandscanner"
+    (lib.cmakeFeature "QtWaylandScanner_EXECUTABLE" "${qtbase}/libexec/qtwaylandscanner")
   ];
 
   meta.platforms = lib.platforms.linux ++ lib.platforms.darwin;
