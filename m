From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/51] xmonad_log_applet: move env variable(s) into env for structuredAttrs
Date: Mon, 09 Feb 2026 21:42:03 +0000
Message-ID: <488870.patch.275a9cc5faf1@nixpkgs.nixlore.dev>
In-Reply-To: <488870@nixpkgs.nixlore.dev>
References: <488870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488870/commits/275a9cc5faf191c3b814177d61fa3869c13f9fa2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmonad_log_applet/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xm/xmonad_log_applet/package.nix b/pkgs/by-name/xm/xmonad_log_applet/package.nix
index 35ee0988a8f2..f5220b859965 100644
--- a/pkgs/by-name/xm/xmonad_log_applet/package.nix
+++ b/pkgs/by-name/xm/xmonad_log_applet/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
 
   # Setup hook replaces ${prefix} in pc files so we cannot use
   # --define-variable=prefix=$prefix
-  PKG_CONFIG_LIBXFCE4PANEL_1_0_LIBDIR = "$(out)/lib";
+  env.PKG_CONFIG_LIBXFCE4PANEL_1_0_LIBDIR = "$(out)/lib";
 
   meta = {
     homepage = "https://github.com/kalj/xmonad-log-applet";
