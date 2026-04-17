From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karlyriceditor: fix build with Qt 6.10
Date: Fri, 17 Apr 2026 07:07:17 +0000
Message-ID: <510800.patch.603229d1929c@nixpkgs.nixlore.dev>
In-Reply-To: <510800@nixpkgs.nixlore.dev>
References: <510800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510800/commits/603229d1929c76f890be6b4f3735a19c948cfaa7
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlyriceditor/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
index 84cfbc99a28e..10d39c569fe1 100644
--- a/pkgs/by-name/ka/karlyriceditor/package.nix
+++ b/pkgs/by-name/ka/karlyriceditor/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchFromGitHub,
+  fetchpatch,
   qt6,
   ffmpeg_4,
   pkg-config,
@@ -18,6 +19,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eW5sO1gjuwIighnlylJQd9QC+07s1MZX/oPyaHIi/Qs=";
   };
 
+  patches = [
+    # fix build with Qt 6.10, remove after next release
+    # https://github.com/gyunaev/karlyriceditor/pull/38
+    (fetchpatch {
+      url = "https://github.com/gyunaev/karlyriceditor/commit/1d5e095cc691d4239c919d78209bdd05e57ed2aa.patch";
+      hash = "sha256-G93OfcQzgv8PhRQa8aUNsjaIt0GcGQxZGe4Eo0xP7TM=";
+    })
+  ];
+
   nativeBuildInputs = [
     qt6.wrapQtAppsHook
     qt6.qmake
