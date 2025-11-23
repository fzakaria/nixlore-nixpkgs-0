From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] woeusb-ng: use --replace-fail in substitution
Date: Sun, 23 Nov 2025 10:36:44 +0000
Message-ID: <464221.patch.3eb56fda3a5c@nixpkgs.nixlore.dev>
In-Reply-To: <464221@nixpkgs.nixlore.dev>
References: <464221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464221/commits/3eb56fda3a5c8ce3422e5e6646cf13fbb04cc204
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woeusb-ng/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wo/woeusb-ng/package.nix b/pkgs/by-name/wo/woeusb-ng/package.nix
index f0ea8bc93543..844fcdac91a4 100644
--- a/pkgs/by-name/wo/woeusb-ng/package.nix
+++ b/pkgs/by-name/wo/woeusb-ng/package.nix
@@ -23,9 +23,11 @@ buildPythonApplication rec {
   };
 
   postPatch = ''
-    substituteInPlace setup.py WoeUSB/*.py miscellaneous/* \
-      --replace "/usr/local/" "$out/" \
-      --replace "/usr/" "$out/"
+    substituteInPlace setup.py WoeUSB/utils.py \
+      --replace-fail "/usr/local/" "$out/" \
+      --replace-fail "/usr/" "$out/"
+    substituteInPlace miscellaneous/WoeUSB-ng.desktop \
+      --replace-fail "/usr/" "$out/" \
   '';
 
   nativeBuildInputs = [
