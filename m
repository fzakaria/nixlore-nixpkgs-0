From: "HypnoticOcelot" <57046530+RealHypnoticOcelot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itch: 26.13.0 -> 26.22.0
Date: Wed, 09 Dec 2026 15:28:19 +0000
Message-ID: <599879.patch.47bb47586d7a@nixpkgs.nixlore.dev>
In-Reply-To: <599879@nixpkgs.nixlore.dev>
References: <599879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599879/commits/47bb47586d7add31f12b122c93a2314267413913
X-GitHub-Login: RealHypnoticOcelot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itch/package.nix | 49 +++++++++++++++-----------------
 1 file changed, 23 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/it/itch/package.nix b/pkgs/by-name/it/itch/package.nix
index c9a14712a105..4e173b07b6bc 100644
--- a/pkgs/by-name/it/itch/package.nix
+++ b/pkgs/by-name/it/itch/package.nix
@@ -9,36 +9,24 @@
   makeWrapper,
   copyDesktopItems,
   makeDesktopItem,
+  writeScript,
 }:
 
-let
-  version = "26.13.0";
-
-  itch-setup = fetchzip {
-    url = "https://broth.itch.zone/itch-setup/linux-amd64/1.29.0/archive.zip";
-    stripRoot = false;
-    hash = "sha256-T4xvso3jJ9XsiG7QTpYdcvcClg2ejbGS4R/+goaHl18=";
-  };
-
-  sparseCheckout = "/release/images/itch-icons";
-  icons =
-    fetchFromGitHub {
-      owner = "itchio";
-      repo = "itch";
-      rev = "v${version}";
-      hash = "sha256-v/2y9F+uigGaVsEy4gaa7WGTByW1wqYosti6AEOsaQQ=";
-      sparseCheckout = [ sparseCheckout ];
-    }
-    + sparseCheckout;
-in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "itch";
-  inherit version;
+  version = "26.22.0";
+  setupVersion = "1.31.0";
 
   src = fetchzip {
     url = "https://github.com/itchio/itch/releases/download/v${finalAttrs.version}/itch-v${finalAttrs.version}-linux-amd64.tar.gz";
     stripRoot = false;
-    hash = "sha256-//QA4aW9uwZ/yhKf1xJRthj36YqfXuu/6yU1yGXQeFo=";
+    hash = "sha256-thje9qhdG+WuZs8HD9Fvq+sdIRh69bcaZwnZocJntmc=";
+  };
+
+  itch-setup = fetchzip {
+    url = "https://broth.itch.zone/itch-setup/linux-amd64/${finalAttrs.setupVersion}/archive.zip";
+    stripRoot = false;
+    hash = "sha256-VMwDPcoZ5+oChD4ftl4Tj+dSmwu2X0AZV0uTRHmZib4=";
   };
 
   nativeBuildInputs = [
@@ -72,9 +60,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     install -Dm644 LICENSE -t "$out/share/licenses/$pkgname/"
     install -Dm644 LICENSES.chromium.html -t "$out/share/licenses/$pkgname/"
 
-    for icon in ${icons}/icon*.png
+    for icon in ${finalAttrs.src}/release/images/itch-icons/icon*.png
     do
-      iconsize="''${icon#${icons}/icon}"
+      iconsize="''${icon#${finalAttrs.src}/release/images/itch-icons/icon}"
       iconsize="''${iconsize%.png}"
       icondir="$out/share/icons/hicolor/''${iconsize}x''${iconsize}/apps/"
       install -Dm644 "$icon" "$icondir/itch.png"
@@ -88,13 +76,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --add-flags ${electron}/bin/electron \
       --add-flags $out/share/itch/resources/app \
       --set BROTH_USE_LOCAL butler,itch-setup \
-      --prefix PATH : ${butler}/bin/:${itch-setup}
+      --prefix PATH : ${butler}/bin/:${finalAttrs.itch-setup}
+  '';
+
+  passthru.updateScript = writeScript "update-${finalAttrs.pname}" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl
+    version="$(curl -s https://broth.itch.zone/itch/linux-amd64/LATEST)"
+    setupversion="$(curl -s https://broth.itch.zone/itch-setup/linux-amd64/LATEST)"
+    update-source-version ${finalAttrs.pname} "$version"
+    update-source-version ${finalAttrs.pname} "$setupversion" --version-key=setupVersion --source-key=itch-setup
   '';
 
   meta = {
     description = "Best way to play itch.io games";
     homepage = "https://github.com/itchio/itch";
-    changelog = "https://github.com/itchio/itch/releases/tag/v${version}";
+    changelog = "https://github.com/itchio/itch/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
