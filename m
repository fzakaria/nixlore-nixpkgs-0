From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] endgame-singularity: replace pygame with pygame-ce
Date: Thu, 01 Jan 2026 15:26:44 +0000
Message-ID: <475917.patch.a71c6e1c3907@nixpkgs.nixlore.dev>
In-Reply-To: <475917@nixpkgs.nixlore.dev>
References: <475917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475917/commits/a71c6e1c390712cdd29d4be347d99b1ffe27ed4c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/en/endgame-singularity/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/endgame-singularity/package.nix b/pkgs/by-name/en/endgame-singularity/package.nix
index 21fd5c4faff5..daa9143f5051 100644
--- a/pkgs/by-name/en/endgame-singularity/package.nix
+++ b/pkgs/by-name/en/endgame-singularity/package.nix
@@ -31,6 +31,11 @@ python3.pkgs.buildPythonApplication {
   srcs = [ main_src ] ++ lib.optional enableDefaultMusicPack music_src;
   sourceRoot = main_src.name;
 
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "pygame>=2.5.2" "pygame-ce"
+  '';
+
   nativeBuildInputs = [ unzip ]; # The music is zipped
 
   build-system = with python3.pkgs; [
@@ -38,7 +43,7 @@ python3.pkgs.buildPythonApplication {
   ];
 
   dependencies = with python3.pkgs; [
-    pygame
+    pygame-ce
     numpy
     polib
   ];
