From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] linux-manual: Handle scripts/kernel-doc.py
Date: Sun, 10 Aug 2025 11:52:43 +0000
Message-ID: <432504.patch.09fe6f80caf4@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/09fe6f80caf4dfa86bcfba6f44630342a459e699
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched the script to Python in 6.16, so handle that.

(cherry picked from commit 40d78d58e3f6e3ee382e97f67dbb893a29d5aa68)
---
 pkgs/by-name/li/linux-manual/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index 62111043d782..d16ed1c9e82f 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   linuxPackages_latest,
   perl,
+  python3,
   man,
 }:
 
@@ -10,7 +11,10 @@ stdenv.mkDerivation {
   pname = "linux-manual";
   inherit (linuxPackages_latest.kernel) version src;
 
-  nativeBuildInputs = [ perl ];
+  nativeBuildInputs = [
+    perl
+    python3
+  ];
   nativeInstallCheckInputs = [ man ];
 
   dontConfigure = true;
@@ -18,8 +22,11 @@ stdenv.mkDerivation {
   doInstallCheck = true;
 
   postPatch = ''
+    # Use scripts/kernel-doc.py here, not scripts/kernel-doc because
+    # patchShebangs skips symlinks
+
     patchShebangs --build \
-      scripts/kernel-doc \
+      scripts/kernel-doc.py \
       scripts/split-man.pl
   '';
 
