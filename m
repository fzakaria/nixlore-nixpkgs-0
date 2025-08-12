From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] telegram-desktop: 5.14.3 -> 5.15.2
Date: Tue, 12 Aug 2025 19:38:09 +0000
Message-ID: <433177.patch.8da45c7c00e1@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177/commits/8da45c7c00e191a9378c7b3be30d9d1141235b45
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 89c4e998997da715646ca1dd00150b414764a153)
---
 .../telegram/telegram-desktop/unwrapped.nix       | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 09817ee2ff8b..778f47c9dfac 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -10,6 +10,10 @@
   python3,
   tdlib,
   tg_owt ? callPackage ./tg_owt.nix { inherit stdenv; },
+  libavif,
+  libheif,
+  libjxl,
+  kimageformats,
   qtbase,
   qtimageformats,
   qtsvg,
@@ -47,14 +51,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "telegram-desktop-unwrapped";
-  version = "5.14.3";
+  version = "5.15.2";
 
   src = fetchFromGitHub {
     owner = "telegramdesktop";
     repo = "tdesktop";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-nNYQpWbBK+E/LAbwTWpNUhs2+wb8iuMfqkxJKjaFmhg=";
+    hash = "sha256-T+gzNY3jPfCWjV9yFEGlz8kNGeAioyDUD2qazM/j05I=";
   };
 
   postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -96,6 +100,13 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     ada
     (tdlib.override { tde2eOnly = true; })
+    # even though the last 3 dependencies are already in `kimageformats`,
+    # because of a logic error in the cmake files, in td 5.15.{1,2} it
+    # doesn't link when you don't add them explicitly
+    kimageformats
+    libavif
+    libheif
+    libjxl
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     protobuf
