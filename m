From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/61] choose-gui: use default SDK on Darwin (14.4)
Date: Tue, 30 Sep 2025 01:44:58 +0000
Message-ID: <447364.patch.e5fd8d4c6164@nixpkgs.nixlore.dev>
In-Reply-To: <447364@nixpkgs.nixlore.dev>
References: <447364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447364/commits/e5fd8d4c6164ef92ce5f3af460626de96a36992e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choose-gui/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ch/choose-gui/package.nix b/pkgs/by-name/ch/choose-gui/package.nix
index 04a74c40d901..7a36bdfd60f8 100644
--- a/pkgs/by-name/ch/choose-gui/package.nix
+++ b/pkgs/by-name/ch/choose-gui/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchFromGitHub,
   xcbuild,
-  apple-sdk_11,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,8 +18,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ xcbuild ];
 
-  buildInputs = [ apple-sdk_11 ];
-
   buildPhase = ''
     runHook preBuild
     xcodebuild -configuration Release SYMROOT="./output" HOME="$(mktemp -d)" build
