From: "samhatter" <sammyvincent2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plex-desktop: enable egl
Date: Sat, 13 Jun 2026 01:23:15 +0000
Message-ID: <531202.patch.bf984d7d49a3@nixpkgs.nixlore.dev>
In-Reply-To: <531202@nixpkgs.nixlore.dev>
References: <531202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531202/commits/bf984d7d49a382895823dbe7cc6322fdfee2afac
X-GitHub-Login: samhatter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plex-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 223a5f394320..399d5b3d07f5 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -177,6 +177,9 @@ buildFHSEnv {
     # These environment variables sometimes silently cause plex to crash.
     unset QT_QPA_PLATFORM QT_STYLE_OVERRIDE
 
+    # Use EGL for Qt's XCB GL integration so libmpv can use direct VAAPI
+    export QT_XCB_GL_INTEGRATION=xcb_egl
+
     set -o allexport
     ${lib.toShellVars extraEnv}
     exec ${plex-desktop}/Plex.sh
