From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] element-desktop: 1.12.1 -> 1.12.2
Date: Thu, 06 Nov 2025 15:21:30 +0000
Message-ID: <459171.patch.42598544552d@nixpkgs.nixlore.dev>
In-Reply-To: <459171@nixpkgs.nixlore.dev>
References: <459171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459171/commits/42598544552dbff85621843108cda0fcf1a87277
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/element-hq/element-desktop/releases/tag/v1.12.2
Full changelog: https://github.com/element-hq/element-desktop/compare/v1.12.1...v1.12.2

(cherry picked from commit a366e979b2389c1b55ce84183c4285e2651402a5)
---
 pkgs/by-name/el/element-desktop/element-desktop-pin.nix   | 6 +++---
 pkgs/by-name/el/element-desktop/yarn.nix                  | 6 ++++++
 pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix | 6 +++---
 3 files changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
index b113722a0d9a..c3c1b7005e3c 100644
--- a/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
+++ b/pkgs/by-name/el/element-desktop/element-desktop-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.12.1";
+  "version" = "1.12.2";
   "hashes" = {
-    "desktopSrcHash" = "sha256-4C4WJ3HjiXh24umt80lWujeiDvRaS1mf2IjCj6+n87U=";
-    "desktopYarnHash" = "sha256-CyP0zy/nJoGolmB/p81jL0qAoD7d5xe5kvlmKW7Yaw8=";
+    "desktopSrcHash" = "sha256-P/pQpI3kyWGGZo1CK0nnkcg52jlVMrhGh8EFWWn0Euc=";
+    "desktopYarnHash" = "sha256-M6vz2u7MQuMW1ag3aJW6s2RI6rU6RC2aFEvVvKwtwaA=";
   };
 }
diff --git a/pkgs/by-name/el/element-desktop/yarn.nix b/pkgs/by-name/el/element-desktop/yarn.nix
index 5a1274349537..159a1db2aaea 100644
--- a/pkgs/by-name/el/element-desktop/yarn.nix
+++ b/pkgs/by-name/el/element-desktop/yarn.nix
@@ -1,5 +1,6 @@
 {
   stdenvNoCC,
+  nodejs,
   yarn,
   cacert,
   git,
@@ -13,6 +14,7 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [
     cacert
+    nodejs
     yarn
     git
   ];
@@ -26,6 +28,10 @@ stdenvNoCC.mkDerivation {
     export YARN_ENABLE_TELEMETRY=0
 
     yarn install --frozen-lockfile --ignore-platform --skip-integrity-check --ignore-scripts --no-progress --non-interactive
+    # Apply upstream patch
+    # Can be removed if upstream removes patches/@types+auto-launch+5.0.5.patch introduced in
+    # https://github.com/element-hq/element-desktop/commit/5e882f8e08d58bf9663c8e3ab33885bf7b3709de
+    node ./node_modules/patch-package/index.js
 
     mkdir -p $out/node_modules
     cp -r node_modules/* $out/node_modules/
diff --git a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
index 1b8cdd761417..0230c5e0b02b 100644
--- a/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/element-web-pin.nix
@@ -1,7 +1,7 @@
 {
-  "version" = "1.12.1";
+  "version" = "1.12.2";
   "hashes" = {
-    "webSrcHash" = "sha256-c9VoR+F33xDvLn4PkPGBXW5+Yl9vX7FzedN6HfjfHEI=";
-    "webYarnHash" = "sha256-Bu0rrzPNRdY5G/nhSlhXpBMq6tcjuc16s0UQR64gUc8=";
+    "webSrcHash" = "sha256-f81axhmX3KRSzlvi7cST/QfmOySkLhTcDTlnpTETQ6c=";
+    "webYarnHash" = "sha256-NvFpyopXQ/ZI96f2kFN6tud4JkdBONgobkr9u9Rk4z4=";
   };
 }
