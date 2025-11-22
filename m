From: "Ilya Fedin" <fedin-ilja2010@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] _64gram: remove unneeded overrides
Date: Sat, 22 Nov 2025 11:35:26 +0000
Message-ID: <463972.patch.84017483665a@nixpkgs.nixlore.dev>
In-Reply-To: <463972@nixpkgs.nixlore.dev>
References: <463972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463972/commits/84017483665af59ad0ec1cdbc99fdd18aa698e77
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no practical need to derivate in cmake arguments or build inputs since 64gram is based on recent enough tdesktop.

This returns Darwin build which stopped to happen since b7af891bce4bad6c2ce1e5cd63bdf9b4b7621174.
---
 pkgs/by-name/_6/_64gram/package.nix | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index 4788f5b14e25..bedfb4245a9a 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -2,10 +2,6 @@
   lib,
   fetchFromGitHub,
   telegram-desktop,
-  alsa-lib,
-  jemalloc,
-  libopus,
-  libpulseaudio,
   withWebkit ? true,
 }:
 
@@ -24,17 +20,6 @@ telegram-desktop.override {
       fetchSubmodules = true;
     };
 
-    buildInputs = (old.buildInputs or [ ]) ++ [
-      alsa-lib
-      jemalloc
-      libopus
-      libpulseaudio
-    ];
-
-    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
-      (lib.cmakeBool "DESKTOP_APP_DISABLE_AUTOUPDATE" true)
-    ];
-
     meta = {
       description = "Unofficial Telegram Desktop providing Windows 64bit build and extra features";
       license = lib.licenses.gpl3Only;
