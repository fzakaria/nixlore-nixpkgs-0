From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] discord: enable strictDeps
Date: Wed, 13 May 2026 09:27:42 +0000
Message-ID: <519731.patch.ef07a3082c55@nixpkgs.nixlore.dev>
In-Reply-To: <519731@nixpkgs.nixlore.dev>
References: <519731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519731/commits/ef07a3082c55a34d9e2f140d98af64d98390bf14
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 93cfcf1f08ae55cdedb345a6d7bf1526881b0f47)
---
 .../networking/instant-messengers/discord/linux.nix  | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 272e68447aed..0f43b3fe0369 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -111,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
     ;
 
   nativeBuildInputs = [
-    alsa-lib
     autoPatchelfHook
     cups
     libdrm
@@ -122,14 +121,21 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
     libxcb
     libxshmfence
-    libgbm
-    nss
     wrapGAppsHook3
     makeShellWrapper
   ];
 
   dontWrapGApps = true;
 
+  buildInputs = [
+    alsa-lib
+    libgbm
+    nspr
+    nss
+  ];
+
+  strictDeps = true;
+
   libPath = lib.makeLibraryPath (
     [
       libcxx
