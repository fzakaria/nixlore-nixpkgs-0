From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telegram-desktop: 7.1.5 -> 7.2.8
Date: Fri, 11 Sep 2026 19:42:06 +0000
Message-ID: <562377.patch.8b6733072abc@nixpkgs.nixlore.dev>
In-Reply-To: <562377@nixpkgs.nixlore.dev>
References: <562377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562377/commits/8b6733072abc641adaa12313ee3d01c991b81ee8
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/telegramdesktop/tdesktop/compare/v7.1.5...v7.2.8

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v7.2.8
---
 .../telegram/telegram-desktop/unwrapped.nix          | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index c06c76e39d3b..7fbbfa8d9e8c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -28,6 +28,8 @@
   microsoft-gsl,
   boost,
   ada,
+  pango,
+  tlottie,
   cmark-gfm,
   libfido2,
   libavif,
@@ -47,14 +49,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "7.1.5";
+  version = "7.2.8";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-FbenDWiv4fxb6GHHsP0P7VLoMk6h+BYcfpomvS22b/c=";
+    hash = "sha256-Hhx65dqKlsoLvh7lEWYxnIiXFFd0qrDKpYYsHdhzqnk=";
   };
 
   nativeBuildInputs = [
@@ -93,6 +95,12 @@ stdenv.mkDerivation (finalAttrs: {
     kcoreaddons
     hunspell
   ]
+  ++ lib.optionals (finalAttrs.pname == "telegram-desktop-unwrapped" && stdenv.hostPlatform.isLinux) [
+    pango
+  ]
+  ++ lib.optionals (finalAttrs.pname == "telegram-desktop-unwrapped") [
+    tlottie
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     apple-sdk_15
     libicns
