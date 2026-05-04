From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mrtg: fix build with gcc15
Date: Mon, 04 May 2026 05:36:30 +0000
Message-ID: <516338.patch.752ea94f23a3@nixpkgs.nixlore.dev>
In-Reply-To: <516338@nixpkgs.nixlore.dev>
References: <516338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516338/commits/752ea94f23a308fdb6f60e66785e8cb1938db74c
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mr/mrtg/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mr/mrtg/package.nix b/pkgs/by-name/mr/mrtg/package.nix
index 0b05834ba47b..a7adb44cb92c 100644
--- a/pkgs/by-name/mr/mrtg/package.nix
+++ b/pkgs/by-name/mr/mrtg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   makeWrapper,
   fetchurl,
+  fetchpatch,
   perl,
   gd,
   rrdtool,
@@ -38,10 +39,18 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # gcc14 broke detection of printf format specifiers
     # building from master seems to be fixed upstream, so next release can (likely) drop the patch
-    # just keep the CFLAGS below
     ./configure-long-long-format-gcc14.patch
+    # fix gcc15 build, remove after next release
+    (fetchpatch {
+      name = "fix-gcc15.patch";
+      url = "https://github.com/oetiker/mrtg/commit/a64a83210643114b3a892e70ce07ded5bd5de054.patch";
+      hash = "sha256-9k16WrCAETuk5DJf5pmeXFHc4AZD9Acmtq/7P24tpwc=";
+      excludes = [ "CHANGES" ];
+      stripLen = 2;
+      extraPrefix = "";
+    })
   ];
-  env.NIX_CFLAGS_COMPILE = "-Werror";
+
   env.NIX_CFLAGS_LINK = "-lm";
 
   postInstall = ''
