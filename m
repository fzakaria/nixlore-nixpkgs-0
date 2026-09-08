From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iannix: fix version, modernize
Date: Tue, 08 Sep 2026 00:33:40 +0000
Message-ID: <561101.patch.9beab1fa62dc@nixpkgs.nixlore.dev>
In-Reply-To: <561101@nixpkgs.nixlore.dev>
References: <561101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561101/commits/9beab1fa62dc156f004fe174e2c434bc9eee2916
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iannix/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ia/iannix/package.nix b/pkgs/by-name/ia/iannix/package.nix
index 843b665bc93f..60ec41f11e30 100644
--- a/pkgs/by-name/ia/iannix/package.nix
+++ b/pkgs/by-name/ia/iannix/package.nix
@@ -9,19 +9,23 @@
 
 stdenv.mkDerivation {
   pname = "iannix";
-  version = "unstable-2020-12-09";
+  version = "0.9.20-b-unstable-2020-12-09";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "buzzinglight";
     repo = "IanniX";
     rev = "287b51d9b90b3e16ae206c0c4292599619f7b159";
-    sha256 = "AhoP+Ok78Vk8Aee/RP572hJeM8O7v2ZTvFalOZZqRy8=";
+    hash = "sha256-AhoP+Ok78Vk8Aee/RP572hJeM8O7v2ZTvFalOZZqRy8=";
   };
 
   nativeBuildInputs = [
     pkg-config
     libsForQt5.qmake
     libsForQt5.wrapQtAppsHook
+    libsForQt5.qtscript
   ];
   buildInputs = [
     alsa-lib
