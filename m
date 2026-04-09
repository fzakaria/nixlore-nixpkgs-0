From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nuxmv: 2.0.0 -> 2.1.0
Date: Thu, 09 Apr 2026 17:48:51 +0000
Message-ID: <508380.patch.77df1099bfb7@nixpkgs.nixlore.dev>
In-Reply-To: <508380@nixpkgs.nixlore.dev>
References: <508380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508380/commits/77df1099bfb7721fd705cbbba9ecb05b0a2a7145
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nuxmv/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nu/nuxmv/package.nix b/pkgs/by-name/nu/nuxmv/package.nix
index ae61e27a36ee..5896cbb0edf8 100644
--- a/pkgs/by-name/nu/nuxmv/package.nix
+++ b/pkgs/by-name/nu/nuxmv/package.nix
@@ -8,17 +8,17 @@
 
 stdenv.mkDerivation rec {
   pname = "nuxmv";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchurl {
-    url = "https://es-static.fbk.eu/tools/nuxmv/downloads/nuXmv-${version}-${
-      if stdenv.hostPlatform.isDarwin then "macosx64" else "linux64"
-    }.tar.gz";
+    url = "https://nuxmv.fbk.eu/downloads/nuXmv-${version}-${
+      if stdenv.hostPlatform.isDarwin then "macos-universal" else "linux64"
+    }.tar.xz";
     sha256 =
       if stdenv.hostPlatform.isDarwin then
-        "sha256-48I+FhJUUam1nMCMMM47CwGO82BYsNz0eHDHXBfqO2E="
+        "sha256-3AoXEPCunzbhYjjUCzXc9m+CPTVwE70udMCfbpucbdU="
       else
-        "sha256-Gf+QgAjTrysZj7qTtt1wcQPganDtO0YtRY4ykhLPzVo=";
+        "sha256-x9/sQ3SbyyMMhX7+gQmbldhouU79n4G8zr5UKjBqfIM=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
@@ -42,6 +42,7 @@ stdenv.mkDerivation rec {
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
+      "aarch64-darwin"
     ];
   };
 }
