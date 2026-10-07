From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aegisub: 3.4.2 -> 3.5.0
Date: Wed, 07 Oct 2026 07:43:17 +0000
Message-ID: <571210.patch.6546ce2975e1@nixpkgs.nixlore.dev>
In-Reply-To: <571210@nixpkgs.nixlore.dev>
References: <571210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571210/commits/6546ce2975e1b5f2c05ebe71eda4cd71b3a12835
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0de44a98cfaafc69fb869b93d66912a3472d1a00)
---
 pkgs/by-name/ae/aegisub/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ae/aegisub/package.nix b/pkgs/by-name/ae/aegisub/package.nix
index 0e9452051f49..1db59dc618fa 100644
--- a/pkgs/by-name/ae/aegisub/package.nix
+++ b/pkgs/by-name/ae/aegisub/package.nix
@@ -18,6 +18,7 @@
   intltool,
   libGL,
   libass,
+  libportal-gtk3,
   libpulseaudio,
   libuchardet,
   luajit,
@@ -45,13 +46,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aegisub";
-  version = "3.4.2";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "TypesettingTools";
     repo = "aegisub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ho+JG570FWbiYZ86CbCKa52j6UNyPIUh8fxpM3vVU/M=";
+    hash = "sha256-Oonk/aDBB6clWeqxNcUtc923dv9eUY5uQyLsWwwVPDw=";
   };
 
   nativeBuildInputs = [
@@ -81,6 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     wxwidgets_3_2
     zlib
   ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libportal-gtk3 ]
   ++ lib.optionals alsaSupport [ alsa-lib ]
   ++ lib.optionals (openalSupport && !stdenv.hostPlatform.isDarwin) [ openal ]
   ++ lib.optionals portaudioSupport [ portaudio ]
@@ -111,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   postPatch = ''
-    patchShebangs tools/respack.py
+    patchShebangs tools/combine-config.py tools/respack.py
 
     # TODO: Tests require wrapped GoogleTest; upstream support for
     # system version?
