From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] neovim-qt-unwrapped: msgpack -> msgpack-c
Date: Sun, 14 Sep 2025 21:48:53 +0000
Message-ID: <443007.patch.6a4d3ebb56e5@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/6a4d3ebb56e5c6c548a0a454b172d9edfda7c380
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neovim-qt-unwrapped/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
index 84bd4936ad78..611204838fc0 100644
--- a/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-qt-unwrapped/package.nix
@@ -5,9 +5,9 @@
   fetchFromGitHub,
   cmake,
   doxygen,
-  msgpack,
+  msgpack-c,
   neovim,
-  python3Packages,
+  python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,18 +30,18 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     doxygen
     libsForQt5.wrapQtAppsHook
+    (python3.withPackages (ps: [
+      ps.jinja2
+      ps.msgpack
+    ]))
   ];
 
   buildInputs = [
     neovim.unwrapped # only used to generate help tags at build time
     libsForQt5.qtbase
     libsForQt5.qtsvg
-  ]
-  ++ (with python3Packages; [
-    jinja2
-    python
-    msgpack
-  ]);
+    msgpack-c
+  ];
 
   preCheck = ''
     # The GUI tests require a running X server, disable them
