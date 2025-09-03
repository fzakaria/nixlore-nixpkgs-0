From: "DJ_Laser" <90146620+DJ-Laser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scdl: Add ffmpeg as a dependency of scdl
Date: Wed, 03 Sep 2025 03:30:49 +0000
Message-ID: <439763.patch.a06090e94a6a@nixpkgs.nixlore.dev>
In-Reply-To: <439763@nixpkgs.nixlore.dev>
References: <439763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439763/commits/a06090e94a6a197545ffe23b538a0887c271a3a4
X-GitHub-Login: DJ-Laser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scdl/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/sc/scdl/package.nix b/pkgs/by-name/sc/scdl/package.nix
index 81109ab74801..38e2c25dc41c 100644
--- a/pkgs/by-name/sc/scdl/package.nix
+++ b/pkgs/by-name/sc/scdl/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3Packages,
   fetchPypi,
+  ffmpeg-headless,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -27,6 +28,15 @@ python3Packages.buildPythonApplication rec {
     filelock
   ];
 
+  # Ensure ffmpeg is available in $PATH:
+  makeWrapperArgs =
+    let
+      packagesToBinPath = [ ffmpeg-headless ];
+    in
+    [
+      ''--prefix PATH : "${lib.makeBinPath packagesToBinPath}"''
+    ];
+
   # No tests in repository
   doCheck = false;
 
