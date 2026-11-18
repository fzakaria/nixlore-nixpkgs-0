From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anki: 26.09.3 -> 26.09.4
Date: Wed, 18 Nov 2026 14:19:47 +0000
Message-ID: <589931.patch.ce90aed9be20@nixpkgs.nixlore.dev>
In-Reply-To: <589931@nixpkgs.nixlore.dev>
References: <589931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589931/commits/ce90aed9be208a7c7c366564c44e6f9e5b03960d
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 98dad606a7668f9a7bdc08aecb7dd19241ecb954)

[Updated yarnHash for yarn-berry_4 on release-26.05, enabled
 `UV_FROZEN`]
---
 pkgs/by-name/an/anki/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
index f04c85a32eb0..20cc37c11d49 100644
--- a/pkgs/by-name/an/anki/package.nix
+++ b/pkgs/by-name/an/anki/package.nix
@@ -38,11 +38,11 @@ let
   inherit (rustPackages_1_97) cargo rustc rustPlatform;
 
   pname = "anki";
-  version = "26.09.3";
+  version = "26.09.4";
   rev = "29bb700b951e3f0c0cb69b77c0180fc1fe33e6ba";
 
-  srcHash = "sha256-N55F8dDDRrCmA8GYP2QtfNs6QQrKhY7D2+yJO+4pqss=";
-  cargoHash = "sha256-2atsCtbtS+0T1h+KqUXI3aGHJFQbQsIaCXSi5KFUz5E=";
+  srcHash = "sha256-T2bDhOHnP2cZQdzZqXvuCK+LwNzWAZsBZcHxVWNvlXU=";
+  cargoHash = "sha256-WWulJOXZU7xxeVgznN1vrELjz7SK+c3nVKMPpOuyRXc=";
   yarnHash = "sha256-qT+N82wIv7I+gMGD86iRjQRhNbcqh9XOrnpPbLI+DXM=";
   pythonDeps =
     with python3Packages;
@@ -231,6 +231,8 @@ python3Packages.buildPythonApplication (finalAttrs: {
     UV_SYSTEM_PYTHON = true;
     UV_PYTHON_DOWNLOADS = "never";
     UV_OFFLINE = "1";
+    # Do not try to resolve the lockfile again if stale
+    UV_FROZEN = "1";
     UV_FIND_LINKS = "${uvWheels}";
   };
 
