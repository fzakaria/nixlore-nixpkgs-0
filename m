From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "qt6.qtbase: override bad cmakeFlag in setup hook; fix finding frameworks"
Date: Mon, 27 Oct 2025 08:25:52 +0000
Message-ID: <456125.patch.3eed620a1744@nixpkgs.nixlore.dev>
In-Reply-To: <456125@nixpkgs.nixlore.dev>
References: <456125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456125/commits/3eed620a17447b535ee8fab0b3793d657211b001
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit dd9fbf60a7167fe933a1ee5fee01a7f9476d5771.
---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index b16805ed09c2..ab35d1906f73 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -292,9 +292,6 @@ stdenv.mkDerivation rec {
     # When this variable is not set, cmake tries to execute xcodebuild
     # to query the version.
     "-DQT_INTERNAL_XCODE_VERSION=0.1"
-    # This should be removed once https://github.com/NixOS/nixpkgs/pull/455592 makes it to master
-    # as it will become redundant.
-    "-DCMAKE_FIND_FRAMEWORK=FIRST"
   ]
   ++ lib.optionals isCrossBuild [
     "-DQT_HOST_PATH=${pkgsBuildBuild.qt6.qtbase}"
