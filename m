From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] imtui: patch for imgui >= 1.91.5
Date: Mon, 30 Mar 2026 19:51:42 +0000
Message-ID: <505089.patch.ffd6024e02f4@nixpkgs.nixlore.dev>
In-Reply-To: <505089@nixpkgs.nixlore.dev>
References: <505089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505089/commits/ffd6024e02f473464242841d7c02f9d1af32f194
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imtui/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/im/imtui/package.nix b/pkgs/by-name/im/imtui/package.nix
index 3236fe0a0cbf..2c9b844f2adb 100644
--- a/pkgs/by-name/im/imtui/package.nix
+++ b/pkgs/by-name/im/imtui/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   imgui,
   ninja,
@@ -35,6 +36,13 @@ stdenv.mkDerivation rec {
     ++ lib.optional withCurl curl
     ++ lib.optional withNcurses ncurses;
 
+  patches = [
+    # update for keyboard interaction in imgui >=1.91.5
+    (fetchpatch {
+      url = "https://github.com/ggerganov/imtui/commit/54e92c15176cfe05d854ccc1d1f071111c80de7f.patch";
+      hash = "sha256-qEdprfmierPn1K2jAJkoMs1agla7Ra1Xk0MhYHnUXu0=";
+    })
+  ];
   postPatch = ''
     cp -r ${imgui.src}/* third-party/imgui/imgui
     chmod -R u+w third-party/imgui
