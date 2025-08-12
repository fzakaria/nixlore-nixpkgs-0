From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] telegram-desktop: 5.15.2 -> 5.15.3
Date: Tue, 12 Aug 2025 19:38:12 +0000
Message-ID: <433177.patch.ee80ff6b859b@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177/commits/ee80ff6b859b6831b3a83f37c3f4bd1db477d6d3
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bf18879f058541050c1325f6a7925df5645054bb)
---
 .../telegram/telegram-desktop/unwrapped.nix     | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index a48e664894fe..584938ec185e 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -10,9 +10,6 @@
   python3,
   tdlib,
   tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
-  libavif,
-  libheif,
-  libjxl,
   kimageformats,
   qtbase,
   qtimageformats,
@@ -51,14 +48,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "5.15.2";
+  version = "5.15.3";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-T+gzNY3jPfCWjV9yFEGlz8kNGeAioyDUD2qazM/j05I=";
+    hash = "sha256-ATGzh9zJezIOZ3uSm3rIV+KQ4XFWJvf5NaJ0ptjzYGc=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -100,17 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     ada
     (tdlib.override { tde2eOnly = true; })
-    # even though the last 3 dependencies are already in `kimageformats`,
-    # because of a logic error in the cmake files, in td 5.15.{1,2} it
-    # doesn't link when you don't add them explicitly
-    #
-    # this has been fixed
-    # (https://github.com/desktop-app/cmake_helpers/pull/413), remove next
-    # release
     kimageformats
-    libavif
-    libheif
-    libjxl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     protobuf
