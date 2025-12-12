From: "Sewer56" <sewer56lol@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mangohud: 0.8.1 -> 0.8.2
Date: Fri, 12 Dec 2025 08:00:46 +0000
Message-ID: <470089.patch.73954e1132e9@nixpkgs.nixlore.dev>
In-Reply-To: <470089@nixpkgs.nixlore.dev>
References: <470089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470089/commits/73954e1132e9f39cea7b11f18a6fac267a47d795
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 539f0615f658e42ba7e965c2cceaa9c6e5c2025b)
---
 pkgs/tools/graphics/mangohud/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/graphics/mangohud/default.nix b/pkgs/tools/graphics/mangohud/default.nix
index 300333f35dc9..d8481387503f 100644
--- a/pkgs/tools/graphics/mangohud/default.nix
+++ b/pkgs/tools/graphics/mangohud/default.nix
@@ -24,10 +24,8 @@
   unzip,
   wayland,
   libXNVCtrl,
-  nlohmann_json,
   spdlog,
   libxkbcommon,
-  glew,
   glfw,
   libXrandr,
   x11Support ? true,
@@ -95,14 +93,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mangohud";
-  version = "0.8.1";
+  version = "0.8.2";
 
   src = fetchFromGitHub {
     owner = "flightlessmango";
     repo = "MangoHud";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-FvPhnOvcYE8vVB5R+ZRmuZxrC9U4GA338V7VAuUlHCE=";
+    hash = "sha256-BZ3R7D2zOlg69rx4y2FzzjpXuPOv913TOz9kSvRN+Wg=";
   };
 
   outputs = [
@@ -190,7 +188,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     dbus
-    nlohmann_json
     spdlog
   ]
   ++ lib.optional waylandSupport wayland
@@ -198,7 +195,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional nvidiaSupport libXNVCtrl
   ++ lib.optional (x11Support || waylandSupport) libxkbcommon
   ++ lib.optionals mangoappSupport [
-    glew
     glfw
     libXrandr
   ];
