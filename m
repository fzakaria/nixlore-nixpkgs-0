From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xmonad_log_applet: fix version, switch to finalAttrs
Date: Tue, 28 Jul 2026 00:15:12 +0000
Message-ID: <546494.patch.4ca017ffaeb1@nixpkgs.nixlore.dev>
In-Reply-To: <546494@nixpkgs.nixlore.dev>
References: <546494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546494/commits/4ca017ffaeb1a9373d22fc1d24d8fab5f4f2ea08
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmonad_log_applet/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xm/xmonad_log_applet/package.nix b/pkgs/by-name/xm/xmonad_log_applet/package.nix
index c45d9c3a4d58..996350e14a1e 100644
--- a/pkgs/by-name/xm/xmonad_log_applet/package.nix
+++ b/pkgs/by-name/xm/xmonad_log_applet/package.nix
@@ -18,10 +18,10 @@
 
 assert desktopSupport == "gnomeflashback" || desktopSupport == "mate" || desktopSupport == "xfce4";
 
-stdenv.mkDerivation rec {
-  version = "unstable-2017-09-15";
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.1.0-unstable-2017-09-15";
   pname = "xmonad-log-applet";
-  name = "xmonad-log-applet-${desktopSupport}-${version}";
+  name = "xmonad-log-applet-${desktopSupport}-${finalAttrs.version}";
 
   src = fetchFromGitHub {
     owner = "kalj";
@@ -70,4 +70,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = [ ];
   };
-}
+})
