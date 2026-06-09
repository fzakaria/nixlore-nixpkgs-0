From: "Ian Mitchell" <mitchell.ian.2001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] supercollider: re-enable QtWebEngine
Date: Tue, 09 Jun 2026 16:40:53 +0000
Message-ID: <530004.patch.fb302af1b5a8@nixpkgs.nixlore.dev>
In-Reply-To: <530004@nixpkgs.nixlore.dev>
References: <530004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530004/commits/fb302af1b5a803cf12d69879e5672855b2bbf131
X-GitHub-Login: pretentiousUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SuperCollider uses QtWebEngine in order to browse the language's
documentation on a local machine---this is critical for people using the
language, since the online documentation may not have access to the
custom UGens or classes that people may have on their machine.
Compilation with QtWebEngine was removed around eight months ago, and this
commit re-enables it.
---
 pkgs/development/interpreters/supercollider/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 078b6782a3d0..f7689a7b25a5 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -65,6 +65,7 @@ stdenv.mkDerivation rec {
     qt6.qtbase
     qt6.qtwebsockets
     qt6.qtwayland
+    qt6.qtwebengine
     readline
   ]
   ++ lib.optional (!stdenv.hostPlatform.isDarwin) alsa-lib;
@@ -74,7 +75,7 @@ stdenv.mkDerivation rec {
   cmakeFlags = [
     "-DSC_WII=OFF"
     "-DSC_EL=${if useSCEL then "ON" else "OFF"}"
-    (lib.cmakeBool "SC_USE_QTWEBENGINE" false)
+    (lib.cmakeBool "SC_USE_QTWEBENGINE" true)
   ];
 
   passthru = {
