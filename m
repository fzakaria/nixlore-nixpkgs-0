From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoscope: remove outdated patch for androguard
Date: Thu, 30 Jul 2026 14:09:42 +0000
Message-ID: <547414.patch.42490608f182@nixpkgs.nixlore.dev>
In-Reply-To: <547414@nixpkgs.nixlore.dev>
References: <547414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547414/commits/42490608f1829d36d8e54deaaf91bc1225d8801b
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffoscope/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
index 1f56e32ed660..adb3db2a24bb 100644
--- a/pkgs/by-name/di/diffoscope/package.nix
+++ b/pkgs/by-name/di/diffoscope/package.nix
@@ -132,9 +132,6 @@ python.pkgs.buildPythonApplication rec {
   postPatch = ''
     # When generating manpage, use the installed version
     substituteInPlace doc/Makefile --replace-fail "../bin" "$out/bin"
-
-    substituteInPlace diffoscope/comparators/apk.py \
-      --replace-fail "from androguard.core.bytecodes import apk" "from androguard.core import apk"
   '';
 
   nativeBuildInputs = [
