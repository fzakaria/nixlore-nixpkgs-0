From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/42] rPackages.{RNifti,RNiftyReg}: fix dependencies
Date: Thu, 09 Jul 2026 14:49:55 +0000
Message-ID: <540016.patch.3cbb1ce23991@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/3cbb1ce23991e5df72344422787fe314b143dbe5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8d614ee1dc2c..ddd18777563a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -584,8 +584,6 @@ let
     ];
     HiCParser = [ pkgs.zlib ];
     yyjsonr = with pkgs; [ zlib.dev ];
-    RNifti = with pkgs; [ zlib.dev ];
-    RNiftyReg = with pkgs; [ zlib.dev ];
     highs = [
       pkgs.which
       pkgs.cmake
@@ -1232,6 +1230,8 @@ let
       netcdf
     ];
     rsbml = [ pkgs.libsbml ];
+    RNifti = [ pkgs.zlib ];
+    RNiftyReg = [ pkgs.zlib ];
     SuperGauss = [ pkgs.fftw ];
     ravetools = with pkgs; [
       pkg-config
