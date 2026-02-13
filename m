From: "Slendi" <slendi@socopon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbass: package for darwin
Date: Fri, 13 Feb 2026 23:02:30 +0000
Message-ID: <490254.patch.d1a849bd960d@nixpkgs.nixlore.dev>
In-Reply-To: <490254@nixpkgs.nixlore.dev>
References: <490254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490254/commits/d1a849bd960d3f38071f79fd43a2cc639063ee41
X-GitHub-Login: slendidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Slendi <slendi@socopon.com>
---
 .../libraries/audio/libbass/default.nix       | 51 ++++++++++++++-----
 1 file changed, 37 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/libraries/audio/libbass/default.nix b/pkgs/development/libraries/audio/libbass/default.nix
index 48a1c8bffb62..395eccd016aa 100644
--- a/pkgs/development/libraries/audio/libbass/default.nix
+++ b/pkgs/development/libraries/audio/libbass/default.nix
@@ -15,20 +15,33 @@
 let
   allBass = {
     bass = {
-      h = "c/bass.h";
+      h = {
+        linux = "c/bass.h";
+        darwin = "bass.h";
+      };
       version = "2.4.18.3";
       so = {
         i686_linux = "libs/x86/libbass.so";
         x86_64-linux = "libs/x86_64/libbass.so";
         armv7l-linux = "libs/armhf/libbass.so";
         aarch64-linux = "libs/aarch64/libbass.so";
+
+        i686-darwin = "libbass.dylib";
+        x86_64-darwin = "libbass.dylib";
+        aarch64-darwin = "libbass.dylib";
+      };
+      url = {
+        linux = "https://web.archive.org/web/20251222154947/https://www.un4seen.com/files/bass24-linux.zip";
+        darwin = "https://web.archive.org/web/20250701055605/https://www.un4seen.com/files/bass24-osx.zip";
+      };
+      hash = {
+        linux = "sha256-3iZk+9MaGn7vTbSNprjChICMXhk8Pu4hWHIR3peGkXI=";
+        darwin = "sha256-n7y1Dl08a7ZmuSH0oQiNl1YDonYSinzqtSf/QB7g81I=";
       };
-      url = "https://web.archive.org/web/20251222154947/https://www.un4seen.com/files/bass24-linux.zip";
-      hash = "sha256-3iZk+9MaGn7vTbSNprjChICMXhk8Pu4hWHIR3peGkXI=";
     };
 
     bass_fx = {
-      h = "C/bass_fx.h";
+      h.linux = "C/bass_fx.h";
       version = "2.4.12.6";
       so = {
         i686_linux = "libs/x86/libbass_fx.so";
@@ -36,12 +49,12 @@ let
         armv7l-linux = "libs/armhf/libbass_fx.so";
         aarch64-linux = "libs/aarch64/libbass_fx.so";
       };
-      url = "https://web.archive.org/web/20250627192213/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
-      hash = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
+      url.linux = "https://web.archive.org/web/20250627192213/https://www.un4seen.com/files/z/0/bass_fx24-linux.zip";
+      hash.linux = "sha256-Hul2ELwnaDV8TDRMDXoFisle31GATDkf3PdkR2K9QTs=";
     };
 
     bassmidi = {
-      h = "bassmidi.h";
+      h.linux = "bassmidi.h";
       version = "2.4.15.3";
       so = {
         i686_linux = "libs/x86/libbassmidi.so";
@@ -49,12 +62,12 @@ let
         armv7l-linux = "libs/armhf/libbassmidi.so";
         aarch64-linux = "libs/aarch64/libbassmidi.so";
       };
-      url = "https://web.archive.org/web/20240501180447/http://www.un4seen.com/files/bassmidi24-linux.zip";
-      hash = "sha256-HrF1chhGk32bKN3jwal44Tz/ENGe/zORsrLPeGAv1OE=";
+      url.linux = "https://web.archive.org/web/20240501180447/http://www.un4seen.com/files/bassmidi24-linux.zip";
+      hash.linux = "sha256-HrF1chhGk32bKN3jwal44Tz/ENGe/zORsrLPeGAv1OE=";
     };
 
     bassmix = {
-      h = "bassmix.h";
+      h.linux = "bassmix.h";
       version = "2.4.12";
       so = {
         i686_linux = "libs/x86/libbassmix.so";
@@ -62,19 +75,29 @@ let
         armv7l-linux = "libs/armhf/libbassmix.so";
         aarch64-linux = "libs/aarch64/libbassmix.so";
       };
-      url = "https://web.archive.org/web/20240930183631/https://www.un4seen.com/files/bassmix24-linux.zip";
-      hash = "sha256-oxxBhsjeLvUodg2SOMDH4wUy5na3nxLTqYkB+iXbOgA=";
+      url.linux = "https://web.archive.org/web/20240930183631/https://www.un4seen.com/files/bassmix24-linux.zip";
+      hash.linux = "sha256-oxxBhsjeLvUodg2SOMDH4wUy5na3nxLTqYkB+iXbOgA=";
     };
   };
 
   dropBass =
     name: bass:
+    let
+      os =
+        if stdenv.hostPlatform.isDarwin then
+          "darwin"
+        else if stdenv.hostPlatform.isLinux then
+          "linux"
+        else
+          throw "Unsupported OS for ${name}: ${stdenv.hostPlatform.system}";
+    in
     stdenv.mkDerivation {
       pname = "lib${name}";
       inherit (bass) version;
 
       src = fetchurl {
-        inherit (bass) hash url;
+        url = bass.url."${os}";
+        hash = bass.hash."${os}";
       };
 
       unpackCmd = ''
@@ -95,7 +118,7 @@ let
         ''
           mkdir -p $out/{lib,include}
           install -m644 -t $out/lib/ ${so}
-          install -m644 -t $out/include/ ${bass.h}
+          install -m644 -t $out/include/ ${bass.h."${os}"}
         '';
 
       meta = {
