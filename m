From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiet: 6.0.0 -> 6.3.0
Date: Mon, 20 Oct 2025 04:15:04 +0000
Message-ID: <453706.patch.b2ae47cd19c8@nixpkgs.nixlore.dev>
In-Reply-To: <453706@nixpkgs.nixlore.dev>
References: <453706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453706/commits/b2ae47cd19c814e24b6427fd7de128c9da1cdec4
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quiet/package.nix | 27 +++++++++++++++++++++------
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qu/quiet/package.nix b/pkgs/by-name/qu/quiet/package.nix
index 44e661d7c1c9..ecf3371104b7 100644
--- a/pkgs/by-name/qu/quiet/package.nix
+++ b/pkgs/by-name/qu/quiet/package.nix
@@ -5,11 +5,15 @@
   appimageTools,
   makeWrapper,
   _7zz,
+  writeShellScript,
+  curl,
+  jq,
+  common-updater-scripts,
 }:
 
 let
   pname = "quiet";
-  version = "6.0.0";
+  version = "6.3.0";
 
   meta = {
     description = "Private, p2p alternative to Slack and Discord built on Tor & IPFS";
@@ -19,25 +23,36 @@ let
     maintainers = with lib.maintainers; [ kashw2 ];
   };
 
+  passthru.updateScript = writeShellScript "update-quiet" ''
+    latestVersion=$(${lib.getExe curl} --fail --location --silent https://api.github.com/repos/TryQuiet/quiet/releases/latest | ${lib.getExe jq} '.tag_name | ltrimstr("@quiet/desktop@")' --raw-output)
+    currentVersion=$(nix eval --raw --file . quiet.version)
+    if [[ "$latestVersion" == "$currentVersion" ]]; then
+      exit 0
+    fi
+    ${lib.getExe' common-updater-scripts "update-source-version"} quiet $latestVersion --system=x86_64-linux --ignore-same-hash
+    hash=$(nix hash convert --to sri --hash-algo sha256 $(nix-prefetch-url $(nix eval --raw --file . quiet.src.url --system aarch64-darwin)))
+    ${lib.getExe' common-updater-scripts "update-source-version"} quiet $latestVersion $hash --system=aarch64-darwin --ignore-same-version --ignore-same-hash
+  '';
+
   linux = appimageTools.wrapType2 {
-    inherit pname version;
+    inherit pname version passthru;
 
     src = fetchurl {
       url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}.AppImage";
-      hash = "sha256-YIkbS3L6DIof9gsgHKaguHIwGggVLjQXPM8o7810Wgs=";
+      hash = "sha256-LRUm2QMYg2oD6USOUYRyNUDf1VHu2txsaCUhbi1Ar5o=";
     };
 
     meta = meta // {
-      platforms = lib.platforms.linux;
+      platforms = [ "x86_64-linux" ];
     };
   };
 
   darwin = stdenv.mkDerivation {
-    inherit pname version;
+    inherit pname version passthru;
 
     src = fetchurl {
       url = "https://github.com/TryQuiet/quiet/releases/download/@quiet/desktop@${version}/Quiet-${version}.dmg";
-      hash = "sha256-B1rT+6U0gjScr1FPuh3xGxkpfumT/8feTJbEbCgXPpo=";
+      hash = "sha256-T3EDgQ2DhYttbRjAklhw/C4paUzkdEx6i6Gi+Jx1N+w=";
     };
 
     nativeBuildInputs = [
