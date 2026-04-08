From: "sm-idk" <43745781+sm-idk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-desktopeditors: add aarch64-linux
Date: Wed, 08 Apr 2026 19:35:48 +0000
Message-ID: <508043.patch.ba65481d6a99@nixpkgs.nixlore.dev>
In-Reply-To: <508043@nixpkgs.nixlore.dev>
References: <508043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508043/commits/ba65481d6a9985c13847278b5e73e23ac3dbd760
X-GitHub-Login: sm-idk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../on/onlyoffice-desktopeditors/package.nix  | 25 ++++++++++++++++---
 .../on/onlyoffice-desktopeditors/update.sh    |  3 ++-
 2 files changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 482374cbdd0d..f6ce8c8cffb2 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -76,13 +76,27 @@ let
     pulseaudio
   ];
 
+  sources = {
+    x86_64-linux = {
+      arch = "amd64";
+      hash = "sha256-L92iTS7+ZVKNCqutBjPYaPIvZ88VZ/jfOecsuiT2ryQ=";
+    };
+    aarch64-linux = {
+      arch = "arm64";
+      hash = "sha256-um0LxqnucrEo+Qg4OxAhMGK+QVJv58qwj4d7+9E6fhI=";
+    };
+  };
+  source =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "unsupported system: ${stdenv.hostPlatform.system}");
+
   derivation = stdenv.mkDerivation rec {
     pname = "onlyoffice-desktopeditors";
-    version = "9.1.0";
+    version = "9.3.1";
     minor = null;
     src = fetchurl {
-      url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-D36E7hYCTJ9Lw9XnB8nxMGMJDJRhM+K+bviuM9uuzhk=";
+      url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_${source.arch}.deb";
+      inherit (source) hash;
     };
 
     nativeBuildInputs = [
@@ -199,7 +213,10 @@ buildFHSEnv {
     homepage = "https://www.onlyoffice.com/";
     downloadPage = "https://github.com/ONLYOFFICE/DesktopEditors/releases";
     changelog = "https://github.com/ONLYOFFICE/DesktopEditors/blob/master/CHANGELOG.md";
-    platforms = [ "x86_64-linux" ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh b/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh
index d7b0bc106fa2..6b1003d24784 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/update.sh
@@ -2,4 +2,5 @@
 #!nix-shell -i bash -p curl jq common-updater-scripts
 
 version="$(curl -sL "https://api.github.com/repos/ONLYOFFICE/DesktopEditors/releases?per_page=1" | jq -r ".[0].tag_name" | sed 's/^v//')"
-update-source-version onlyoffice-bin "$version"
+update-source-version onlyoffice-desktopeditors "$version" --source-key=sources.x86_64-linux.hash --system=x86_64-linux
+update-source-version onlyoffice-desktopeditors "$version" --source-key=sources.aarch64-linux.hash --system=aarch64-linux --ignore-same-version
