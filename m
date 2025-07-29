From: "dramforever" <dramforever@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-manual: Handle scripts/kernel-doc.py
Date: Tue, 29 Jul 2025 21:06:11 +0000
Message-ID: <429461.patch.40d78d58e3f6@nixpkgs.nixlore.dev>
In-Reply-To: <429461@nixpkgs.nixlore.dev>
References: <429461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429461/commits/40d78d58e3f6e3ee382e97f67dbb893a29d5aa68
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream switched the script to Python in 6.16, so handle that.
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
 
