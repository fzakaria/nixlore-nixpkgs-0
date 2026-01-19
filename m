From: "Egor Konovalov" <egor.konovalov@vmssoftware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] anki: rearrange hooks
Date: Mon, 19 Jan 2026 08:37:47 +0000
Message-ID: <481574.patch.63140f6dfb28@nixpkgs.nixlore.dev>
In-Reply-To: <481574@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574/commits/63140f6dfb2845fa48ec4d17002345d2b37c3963
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anki/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index ba23feae2d8d..10c3e348785b 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -154,8 +154,6 @@ python3Packages.buildPythonApplication rec {
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
 
-  dontWrapGApps = true;
-
   nativeCheckInputs = with python3Packages; [
     pytest
     mock
@@ -174,6 +172,7 @@ python3Packages.buildPythonApplication rec {
 
   dontUseNinjaInstall = false;
   dontWrapQtApps = true;
+  dontWrapGApps = true;
 
   env = {
     # Activate optimizations
