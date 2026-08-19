From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] media-player-info: cleanup build dependencies
Date: Wed, 19 Aug 2026 20:29:14 +0000
Message-ID: <554456.patch.1cf9612a977e@nixpkgs.nixlore.dev>
In-Reply-To: <554456@nixpkgs.nixlore.dev>
References: <554456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554456/commits/1cf9612a977ed0143c42b4cd71f2b15adb627742
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/media-player-info/package.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/me/media-player-info/package.nix b/pkgs/by-name/me/media-player-info/package.nix
index acd071feadd8..34f9e3bcf63e 100644
--- a/pkgs/by-name/me/media-player-info/package.nix
+++ b/pkgs/by-name/me/media-player-info/package.nix
@@ -7,7 +7,6 @@
   python3,
   udev,
   udevCheckHook,
-  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -22,15 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VoMr5Lxy6u/BA/9t65/S8AW41YU0FLp6eftYUVdoMjY=";
   };
 
-  buildInputs = [
-    udev
-    systemd
-  ];
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
-    python3
     udevCheckHook
+
+    # used at *build* time only
+    python3
+    udev
   ];
 
   doInstallCheck = true;
