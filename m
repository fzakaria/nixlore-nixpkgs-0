From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] opencv: enable strictDeps and structuredAttrs
Date: Fri, 04 Dec 2026 07:54:03 +0000
Message-ID: <597390.patch.cbe88f4e7ba3@nixpkgs.nixlore.dev>
In-Reply-To: <597390@nixpkgs.nixlore.dev>
References: <597390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597390/commits/cbe88f4e7ba3c99a110922e2e9a7db57c6a3557d
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/opencv/4.x.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
index 0a8bf4b4d7d5..615841fc9c78 100644
--- a/pkgs/development/libraries/opencv/4.x.nix
+++ b/pkgs/development/libraries/opencv/4.x.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchFromGitHub,
+  bashNonInteractive,
   cmake,
   pkg-config,
   unzip,
@@ -342,6 +343,7 @@ effectiveStdenv.mkDerivation {
     '');
 
   buildInputs = [
+    bashNonInteractive # Shebang of setup_vars_opencv4.sh
     boost
     gflags
     glib
@@ -451,6 +453,9 @@ effectiveStdenv.mkDerivation {
 
   propagatedBuildInputs = optionals enablePython [ pythonPackages.numpy ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     pkg-config
