From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] persepolis: fix makeWrapperArgs
Date: Thu, 08 Oct 2026 18:09:20 +0000
Message-ID: <571813.patch.2bbb2d5efe34@nixpkgs.nixlore.dev>
In-Reply-To: <571813@nixpkgs.nixlore.dev>
References: <571813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571813/commits/2bbb2d5efe34df2ee3a85935875d495ee18a3d84
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/persepolis/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pe/persepolis/package.nix b/pkgs/by-name/pe/persepolis/package.nix
index f07b52fad3dd..5910717951ab 100644
--- a/pkgs/by-name/pe/persepolis/package.nix
+++ b/pkgs/by-name/pe/persepolis/package.nix
@@ -31,14 +31,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   ];
 
   # feed args to wrapPythonApp
-  makeWrapperArgs = [
-    "--prefix PATH : ${
-      lib.makeBinPath [
-        ffmpeg
-      ]
-    }"
-    "\${qtWrapperArgs[@]}"
-  ];
+  preFixup = ''
+    makeWrapperArgs+=(
+      "--prefix" "PATH" ":" "${lib.makeBinPath [ ffmpeg ]}"
+      "''${qtWrapperArgs[@]}"
+    )
+  '';
 
   propagatedBuildInputs = (
     with python3.pkgs;
