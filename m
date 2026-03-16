From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distcc: 2021-03-11 -> 3.4
Date: Mon, 16 Mar 2026 22:32:58 +0000
Message-ID: <500536.patch.8a8ff586cccb@nixpkgs.nixlore.dev>
In-Reply-To: <500536@nixpkgs.nixlore.dev>
References: <500536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500536/commits/8a8ff586cccbec8954052427f6023873897dc490
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/distcc/default.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
index 51541298b9bc..26d7a72f675b 100644
--- a/pkgs/development/tools/misc/distcc/default.nix
+++ b/pkgs/development/tools/misc/distcc/default.nix
@@ -15,20 +15,21 @@
   procps,
   libiberty_static,
   runtimeShell,
+  gitUpdater,
   sysconfDir ? "", # set this parameter to override the default value $out/etc
   static ? false,
 }:
 
 let
   pname = "distcc";
-  version = "2021-03-11";
+  version = "3.4";
   distcc = stdenv.mkDerivation {
     inherit pname version;
     src = fetchFromGitHub {
       owner = "distcc";
       repo = "distcc";
-      rev = "de21b1a43737fbcf47967a706dab4c60521dbbb1";
-      sha256 = "0zjba1090awxkmgifr9jnjkxf41zhzc4f6mrnbayn3v6s77ca9x4";
+      tag = "v${version}";
+      hash = "sha256-S3EHJ8s+bYWBmOfKP5ErNSa+UIalIK82MgKhWvPnwFo=";
     };
 
     nativeBuildInputs = [
@@ -95,6 +96,10 @@ let
             chmod +x $out/bin/g++
           fi
         '');
+
+      updateScript = gitUpdater {
+        rev-prefix = "v";
+      };
     };
 
     meta = {
