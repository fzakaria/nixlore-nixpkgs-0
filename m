From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/44] charles: use copyDesktopItems for desktop entry installation
Date: Mon, 21 Sep 2026 07:20:32 +0000
Message-ID: <565437.patch.1afc6a0a782d@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437/commits/1afc6a0a782d51d30d10f6faa5da6c636ef26eb9
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/charles/default.nix            | 59 ++++++++++---------
 1 file changed, 31 insertions(+), 28 deletions(-)

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 84e6ff3de4fa..b24703094081 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   makeWrapper,
   makeDesktopItem,
+  copyDesktopItems,
   fetchurl,
   undmg,
   glib,
@@ -28,30 +29,6 @@ let
       srcData =
         sources.${stdenv.hostPlatform.system}
           or (throw "Unsupported system: ${stdenv.hostPlatform.system} for Charles ${version}. Supported systems are: ${lib.concatStringsSep ", " (builtins.attrNames sources)}");
-
-      desktopItem = makeDesktopItem {
-        categories = [
-          "Network"
-          "Development"
-          "WebDevelopment"
-          "Java"
-        ];
-        desktopName = "Charles";
-        exec = "${mainProgram} %F";
-        genericName = "Web Debugging Proxy";
-        icon = "charles-proxy" + lib.optionalString (lib.versionAtLeast version "5.0") "5";
-        mimeTypes = [
-          "application/x-charles-savedsession"
-          "application/x-charles-savedsession+xml"
-          "application/x-charles-savedsession+json"
-          "application/har+json"
-          "application/vnd.tcpdump.pcap"
-          "application/x-charles-trace"
-        ];
-        name = "Charles";
-        startupNotify = true;
-      };
-
     in
     stdenv.mkDerivation {
       pname = "charles";
@@ -65,7 +42,36 @@ let
         ]; # HTTP 104 otherwise
       };
 
-      nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];
+      nativeBuildInputs = [
+        makeWrapper
+        copyDesktopItems
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];
+
+      desktopItems = [
+        (makeDesktopItem {
+          categories = [
+            "Network"
+            "Development"
+            "WebDevelopment"
+            "Java"
+          ];
+          desktopName = "Charles";
+          exec = "${mainProgram} %F";
+          genericName = "Web Debugging Proxy";
+          icon = "charles-proxy" + lib.optionalString (lib.versionAtLeast version "5.0") "5";
+          mimeTypes = [
+            "application/x-charles-savedsession"
+            "application/x-charles-savedsession+xml"
+            "application/x-charles-savedsession+json"
+            "application/har+json"
+            "application/vnd.tcpdump.pcap"
+            "application/x-charles-trace"
+          ];
+          name = "Charles";
+          startupNotify = true;
+        })
+      ];
 
       sourceRoot = if stdenv.hostPlatform.isDarwin then "." else null;
 
@@ -97,9 +103,6 @@ let
               install -D -m644 $fn $out/share/java/$(basename $fn)
             done
 
-            mkdir -p $out/share/applications
-            ln -s ${desktopItem}/share/applications/* $out/share/applications/
-
             ${
               if lib.versionOlder version "4.0" then
                 ''
