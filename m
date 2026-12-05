From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] volanta: 1.18.1 -> 1.19.2
Date: Sat, 05 Dec 2026 15:12:55 +0000
Message-ID: <597966.patch.5cb4912ddd2c@nixpkgs.nixlore.dev>
In-Reply-To: <597966@nixpkgs.nixlore.dev>
References: <597966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597966/commits/5cb4912ddd2c50735909c5df3c6a9c684d8fe25b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: SirBerg <benno@boerg.co>
(cherry picked from commit 530033600b0c257322cc43dfb20f42bf33a357f1)
---
 pkgs/by-name/vo/volanta/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/vo/volanta/package.nix b/pkgs/by-name/vo/volanta/package.nix
index 5c68778ff6f9..6e0863f161a8 100644
--- a/pkgs/by-name/vo/volanta/package.nix
+++ b/pkgs/by-name/vo/volanta/package.nix
@@ -9,11 +9,15 @@
 }:
 let
   pname = "volanta";
-  version = "1.18.1";
-  build = "1dffdcab";
+  version = "1.19.2";
+  build = "edd889be";
   src = fetchurl {
     url = "https://cdn.volanta.app/software/volanta-app/${version}-${build}/volanta-${version}.AppImage";
-    hash = "sha256-sNrTus5AstRy9eHJhiXADotGpcjpARczpKX3DuYqSco=";
+    hash = "sha512-tLulnX9kZXE9OuNY5UdMNf7vPO7AfEXVuCYyFYelvdaZgXuL6PR7NHFwhXke/Qs8zY4Epg6MqXRTAV6kWpIKuA==";
+    curlOptsList = [
+      "--user-agent"
+      "Mozilla/5.0 (X11; Linux x86_64) Gecko/20100101 Firefox/160.0"
+    ];
   };
   appImageContents = appimageTools.extract { inherit pname version src; };
 in
@@ -36,7 +40,7 @@ appimageTools.wrapType2 {
   passthru = {
     inherit src build;
     updateScript = writeShellScript "update-volanta" ''
-      LATEST_YML=$(curl --fail --silent https://api.volanta.app/api/v1/ClientUpdate/latest-linux.yml)
+      LATEST_YML=$(curl --fail --silent --user-agent "Mozilla/5.0 (X11; Linux x86_64) Gecko/20100101 Firefox/160.0" https://api.volanta.app/api/v1/ClientUpdate/latest-linux.yml)
       VERSION=$(echo "$LATEST_YML" | grep -E '^version:' | awk '{print $2}')
       BUILD=$(echo "$LATEST_YML" | grep -E 'url: .*/volanta-app/' | sed -E 's/.*volanta-app\/[0-9.]+-([0-9a-f]+)\/.*/\1/' | head -n1)
       ${lib.getExe' common-updater-scripts "update-source-version"} volanta $BUILD --version-key=build || true
