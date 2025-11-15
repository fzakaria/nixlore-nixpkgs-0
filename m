From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] supercollider: add wayland support to ide
Date: Sat, 15 Nov 2025 22:21:08 +0000
Message-ID: <462061.patch.8425907dceaa@nixpkgs.nixlore.dev>
In-Reply-To: <462061@nixpkgs.nixlore.dev>
References: <462061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462061/commits/8425907dceaa86df8ea036695cab3ff675d6b76f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

else we get the typical:

```
➜ ./result/bin/scide
qt.qpa.plugin: Could not find the Qt platform plugin "wayland" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

Available platform plugins are: eglfs, linuxfb, minimal, minimalegl, offscreen, vnc, xcb.
```
---
 pkgs/development/interpreters/supercollider/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 9fc4e5f1d309..cd6e5c384c1a 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -20,6 +20,7 @@
   qtwebengine,
   readline,
   qtwebsockets,
+  qtwayland,
   useSCEL ? false,
   emacs,
   gitUpdater,
@@ -73,6 +74,7 @@ mkDerivation rec {
     libXt
     qtbase
     qtwebsockets
+    qtwayland
     readline
   ]
   ++ lib.optional withWebengine qtwebengine
