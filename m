From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gargoyle: add update script
Date: Tue, 01 Dec 2026 06:03:59 +0000
Message-ID: <595956.patch.5448f8584046@nixpkgs.nixlore.dev>
In-Reply-To: <595956@nixpkgs.nixlore.dev>
References: <595956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595956/commits/5448f8584046894900b1b51af559fee703df9630
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/gargoyle/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 84138802be47..cc92a49a0476 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -13,6 +13,7 @@
   libsndfile,
   libvorbis,
   mpg123,
+  nix-update-script,
   qt6,
 }:
 
@@ -62,6 +63,13 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "WITH_QT6" true)
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^([0-9.]+)$"
+    ];
+  };
+
   meta = {
     homepage = "http://ccxvii.net/gargoyle/";
     license = lib.licenses.gpl2Plus;
