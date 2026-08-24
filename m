From: "Shogo Takata" <shogo-takata@st.go.tuat.ac.jp>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] super-productivity: fix build on Darwin
Date: Mon, 24 Aug 2026 06:58:14 +0000
Message-ID: <555969.patch.f32896f90ad1@nixpkgs.nixlore.dev>
In-Reply-To: <555969@nixpkgs.nixlore.dev>
References: <555969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555969/commits/f32896f90ad1e6124042c59b27386c41d107e4a3
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the beforePack hook which regenerates the macOS icon using
/usr/bin/iconutil, as host tools are unavailable in the Nix sandbox.
Use the complete, checked-in build/icon.icns instead.

(cherry picked from commit 3d83c66e6de83ab24aea32c1850f8c751d69894e)
---
 pkgs/by-name/su/super-productivity/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index 1b205445b037..9d7576aa34a0 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -112,6 +112,12 @@ buildNpmPackage rec {
     # not our app directory, so it would search the wrong location.
     substituteInPlace electron/idle-time-handler.ts \
       --replace-fail "path.dirname(process.execPath)" "path.dirname(app.getAppPath())"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # build/icon.icns is checked in and already contains all ten macOS icon
+    # representations. Avoid regenerating it with sandbox-unavailable iconutil.
+    substituteInPlace electron-builder.yaml \
+      --replace-fail "beforePack: ./tools/beforePack.js" ""
   '';
 
   buildPhase = ''
