From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] streamlink: 8.4.0 -> 8.5.0
Date: Thu, 17 Sep 2026 02:40:53 +0000
Message-ID: <564086.patch.6506e519d4aa@nixpkgs.nixlore.dev>
In-Reply-To: <564086@nixpkgs.nixlore.dev>
References: <564086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564086/commits/6506e519d4aa586936b001a05403b935f75cf6e2
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://streamlink.github.io/changelog.html#streamlink-8-5-0-2026-08-01
(cherry picked from commit b55eb32894242935c577820692614ac82a367c57)
---
 pkgs/by-name/st/streamlink/package.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/st/streamlink/package.nix b/pkgs/by-name/st/streamlink/package.nix
index ec665ae01763..23e22581b3d9 100644
--- a/pkgs/by-name/st/streamlink/package.nix
+++ b/pkgs/by-name/st/streamlink/package.nix
@@ -7,29 +7,22 @@
   extras ? [
     "decompress"
   ],
-  fetchpatch2,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "streamlink";
-  version = "8.4.0";
+  version = "8.5.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-9HfpSTM2vLfDorEO6nKmCumn9J6WitoNTQG/946sRLs=";
+    hash = "sha256-gIJwNzTfe+BzfE2b4d6/VyquZmnP5cWJFEGnoWNv8yA=";
   };
 
   patches = [
     (replaceVars ./ffmpeg-path.patch {
       ffmpeg = lib.getExe ffmpeg;
     })
-    # remove when bumping to >8.4.0
-    (fetchpatch2 {
-      name = "fix-read-timeout-test.patch";
-      url = "https://github.com/streamlink/streamlink/commit/a1875a2c85cef47ddf6b1375c3651d52c8e799a1.patch?full_index=1";
-      hash = "sha256-9C4NedVyuk0ed3JvpKtvxei3Wo+r4SPlQXbBpoRXZ4k=";
-    })
   ];
 
   nativeBuildInputs = with python3Packages; [
