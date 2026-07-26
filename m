From: "Michal Sojka" <michal.sojka@cvut.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ikiwiki: add updater script
Date: Sun, 26 Jul 2026 06:47:46 +0000
Message-ID: <545862.patch.9c5f8f3f0563@nixpkgs.nixlore.dev>
In-Reply-To: <545862@nixpkgs.nixlore.dev>
References: <545862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545862/commits/9c5f8f3f05633055630bd3b17dfef9d6e2f6a86f
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/ikiwiki/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/ikiwiki/default.nix b/pkgs/applications/misc/ikiwiki/default.nix
index 873074ca711a..0a049507662d 100644
--- a/pkgs/applications/misc/ikiwiki/default.nix
+++ b/pkgs/applications/misc/ikiwiki/default.nix
@@ -9,6 +9,7 @@
   ImageMagick,
   which,
   highlight,
+  gitUpdater,
   gitSupport ? false,
   git,
   docutilsSupport ? false,
@@ -135,6 +136,12 @@ stdenv.mkDerivation rec {
   checkTarget = "test";
   doCheck = true;
 
+  passthru.updateScript = gitUpdater {
+    # No nicer place to find latest release.
+    url = "git://git.ikiwiki.info/";
+    allowedVersions = "^[0-9]";
+  };
+
   meta = {
     description = "Wiki compiler, storing pages and history in a RCS";
     homepage = "http://ikiwiki.info/";
