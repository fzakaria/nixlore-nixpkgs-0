From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] xfce.xfce4-session: 4.20.2 -> 4.20.3
Date: Fri, 15 Aug 2025 15:50:02 +0000
Message-ID: <434007.patch.921a9fd41a9e@nixpkgs.nixlore.dev>
In-Reply-To: <434007@nixpkgs.nixlore.dev>
References: <434007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434007/commits/921a9fd41a9eeb1e7aa7453411bb481439518185
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/xfce/xfce4-session/-/compare/xfce4-session-4.20.2...xfce4-session-4.20.3
---
 .../xfce/core/xfce4-session/default.nix       | 21 ++-----------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/desktops/xfce/core/xfce4-session/default.nix b/pkgs/desktops/xfce/core/xfce4-session/default.nix
index 91e8d59800b6..344a88951036 100644
--- a/pkgs/desktops/xfce/core/xfce4-session/default.nix
+++ b/pkgs/desktops/xfce/core/xfce4-session/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   mkXfceDerivation,
-  fetchpatch,
   polkit,
   exo,
   libxfce4util,
@@ -19,25 +18,9 @@
 mkXfceDerivation {
   category = "xfce";
   pname = "xfce4-session";
-  version = "4.20.2";
+  version = "4.20.3";
 
-  sha256 = "sha256-wd+8W9Z0dH7bqILBUNG9YxpRf8TnRJ/7b3QviM1HVnY=";
-
-  patches = [
-    # Use syntax compatible with most sh shells
-    # The `**` syntax is a bash extension
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/xfce/xfce4-session/-/commit/53d6e20a29948ae7aa179447cef0704786b77f8b.patch";
-      hash = "sha256-c8IU1VOcEYdZJy8Eq2wqSL5tTXt7gKfGOs7jxb8npOE=";
-    })
-
-    # wayland: start a D-Bus session only if there isn't one already
-    # https://gitlab.xfce.org/xfce/xfce4-session/-/issues/218
-    (fetchpatch {
-      url = "https://gitlab.xfce.org/xfce/xfce4-session/-/commit/f6e2805b8a7742172f399d78618313bcb28bf095.patch";
-      hash = "sha256-EViVialDbdLH2SGUtcroo5iGc+B4HVJajV7PMl5q6vs=";
-    })
-  ];
+  sha256 = "sha256-HfVspmAkjuGgoI87VHNHFGZP17ZA0b31llY93gUtWxs=";
 
   buildInputs = [
     exo
