From: =?utf-8?q?Daniel_=C8=98erb=C4=83nescu?= <daniel@serbanescu.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcstar: 1.8.0 -> 1.8.1
Date: Sat, 04 Jul 2026 16:18:39 +0000
Message-ID: <538428.patch.6321ef9e9279@nixpkgs.nixlore.dev>
In-Reply-To: <538428@nixpkgs.nixlore.dev>
References: <538428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538428/commits/6321ef9e927983896aa145d69905e7cf09c136a1
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gc/gcstar/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gc/gcstar/package.nix b/pkgs/by-name/gc/gcstar/package.nix
index 0f282e663f7e..3388908e8d99 100644
--- a/pkgs/by-name/gc/gcstar/package.nix
+++ b/pkgs/by-name/gc/gcstar/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gcstar";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitLab {
     owner = "Kerenoc";
     repo = "GCstar";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-37yjKI4l/nUzDnra1AGxDQxNafMsLi1bSifG6pz33zg=";
+    hash = "sha256-cVDOu1BH3WEHhaHa5d8usTrc5M8ZKaKCLNzsSIC+HsU=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook3 ];
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     JSON
     ImageExifTool
     librelative
+    LocaleCodes
     LWP
     LWPProtocolHttps
     MP3Info
@@ -45,6 +46,9 @@ stdenv.mkDerivation (finalAttrs: {
     XMLParser
   ];
 
+  # DateTime::Format::Strptime requires lang locale to be defined for correct date formatting.
+  env.LANG = "C.UTF-8";
+
   installPhase = ''
     runHook preInstall
 
