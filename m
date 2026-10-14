From: "Ross Carter" <rcarter@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygobject3: avoid leaking native python when cross compiling
Date: Wed, 14 Oct 2026 21:07:41 +0000
Message-ID: <574145.patch.8af02c823e96@nixpkgs.nixlore.dev>
In-Reply-To: <574145@nixpkgs.nixlore.dev>
References: <574145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574145/commits/8af02c823e96d007f99e53b94dd11332e6255fde
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.7, claude-opus-4-7[1m])
---
 pkgs/development/python-modules/pygobject/3.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
index dae57e9a2eaf..7cc84bc9b6ab 100644
--- a/pkgs/development/python-modules/pygobject/3.nix
+++ b/pkgs/development/python-modules/pygobject/3.nix
@@ -50,13 +50,14 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ ncurses ];
 
-  propagatedBuildInputs = [
-    gobject-introspection # e.g. try building: python3Packages.urwid python3Packages.pydbus
-  ]
-  ++ lib.optionals withCairo [
+  propagatedBuildInputs = lib.optionals withCairo [
     pycairo
   ];
 
+  propagatedNativeBuildInputs = [
+    gobject-introspection.setupHook
+  ];
+
   # Fixes https://github.com/NixOS/nixpkgs/issues/378447
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
     export PKG_CONFIG_PATH=${lib.getDev python}/lib/pkgconfig:$PKG_CONFIG_PATH
