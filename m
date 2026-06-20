From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] diffoscope: fix aarch64-linux eval
Date: Sat, 20 Jun 2026 20:13:53 +0000
Message-ID: <533711.patch.861e3956379c@nixpkgs.nixlore.dev>
In-Reply-To: <533711@nixpkgs.nixlore.dev>
References: <533711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533711/commits/861e3956379cd51a03fcfad857c8ed5e8426fa70
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00bca9c4a83fff77657450e5704b89e0b7082667)
---
 pkgs/by-name/di/diffoscope/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index c3b3324d098b..48613d736d09 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -209,11 +209,9 @@ python.pkgs.buildPythonApplication rec {
     ])
     ++ lib.optionals enableBloat (
       [
-        aapt
         abootimg
         apksigcopier
         apksigner
-        apktool
         cbfstool
         colord
         enjarify
@@ -257,6 +255,12 @@ python.pkgs.buildPythonApplication rec {
       ])
       # oggvideotools is broken on Darwin, please put it back when it will be fixed?
       ++ lib.optionals stdenv.hostPlatform.isLinux [ oggvideotools ]
+      # Causes an eval failure
+      # See https://github.com/NixOS/nixpkgs/issues/463873
+      ++ lib.optionals (!stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isAarch64) [
+        aapt
+        apktool
+      ]
     )
   );
 
