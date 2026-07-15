From: "misumisumi" <s.kobayashi@misumi-sumi.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deskreen: 2.0.4 -> 3.2.16
Date: Wed, 15 Jul 2026 02:00:13 +0000
Message-ID: <542033.patch.a1f1ce91f4d4@nixpkgs.nixlore.dev>
In-Reply-To: <542033@nixpkgs.nixlore.dev>
References: <542033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542033/commits/a1f1ce91f4d41bebf6b594ea0e836545376724ba
X-GitHub-Login: misumisumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deskreen/package.nix | 67 +++++++++++++++-------------
 1 file changed, 37 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/de/deskreen/package.nix b/pkgs/by-name/de/deskreen/package.nix
index b8f091919bee..7747ac41388f 100644
--- a/pkgs/by-name/de/deskreen/package.nix
+++ b/pkgs/by-name/de/deskreen/package.nix
@@ -4,35 +4,39 @@
   fetchurl,
   appimageTools,
 }:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
+appimageTools.wrapType2 rec {
   pname = "deskreen";
-  version = "2.0.4";
-
-  src = fetchurl {
-    url = "https://github.com/pavlobu/deskreen/releases/download/v${finalAttrs.version}/Deskreen-${finalAttrs.version}.AppImage";
-    hash = "sha256-0jI/mbXaXanY6ay2zn+dPWGvsqWRcF8aYHRvfGVsObE=";
-  };
-  deskreenUnwrapped = appimageTools.wrapType2 {
-    inherit (finalAttrs) pname version;
-    src = finalAttrs.src;
-  };
-
-  buildInputs = [
-    finalAttrs.deskreenUnwrapped
-  ];
-
-  dontUnpack = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    ln -s ${finalAttrs.deskreenUnwrapped}/bin/deskreen $out/bin/deskreen
-
-    runHook postInstall
-  '';
+  version = "3.2.16";
+
+  src =
+    let
+      sources = {
+        x86_64-linux = {
+          arch = "x86_64";
+          hash = "sha256-JcVKRINEWHJXzpdyiMSzx+cp/BzHBhrXRxYizQmkerI=";
+        };
+        aarch64-linux = {
+          arch = "arm64";
+          hash = "sha256-FDZz3Aarz9j8ppaLO6C1IhVKr7Dns77fLdQQCaCoKg0=";
+        };
+      };
+      inherit (stdenvNoCC.hostPlatform) system;
+    in
+    fetchurl {
+      url = "https://github.com/pavlobu/deskreen/releases/download/v${version}/deskreen-ce-${version}-${sources.${system}.arch}.AppImage";
+      inherit (sources.${system}) hash;
+    };
+  extraInstallCommands =
+    let
+      contents = appimageTools.extractType2 { inherit pname version src; };
+    in
+    ''
+      install -m 444 -D ${contents}/deskreen-ce.desktop $out/share/applications/deskreen-ce.desktop
+      install -m 444 -D ${contents}/usr/share/icons/hicolor/256x256/apps/deskreen-ce.png \
+        $out/share/icons/hicolor/512x512/apps/deskreen-ce.png
+      substituteInPlace $out/share/applications/deskreen-ce.desktop \
+        --replace-fail 'Exec=AppRun' 'Exec=deskreen'
+    '';
 
   meta = {
     description = "Turn any device into a secondary screen for your computer";
@@ -42,6 +46,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       leo248
     ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
   };
-})
+}
