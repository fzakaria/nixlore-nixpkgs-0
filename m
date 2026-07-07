From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proton-vpn: 6.5.0 -> 6.5.1
Date: Tue, 07 Jul 2026 22:40:27 +0000
Message-ID: <539399.patch.49530795fcb6@nixpkgs.nixlore.dev>
In-Reply-To: <539399@nixpkgs.nixlore.dev>
References: <539399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539399/commits/49530795fcb6b7507e692b52b9f6405e1c1bcf42
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/pr/proton-vpn/darwin.nix | 36 +++++++++++++++++++--------
 1 file changed, 25 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/darwin.nix b/pkgs/by-name/pr/proton-vpn/darwin.nix
index b5985c5e7ae4..f688f1d78e1f 100644
--- a/pkgs/by-name/pr/proton-vpn/darwin.nix
+++ b/pkgs/by-name/pr/proton-vpn/darwin.nix
@@ -4,15 +4,19 @@
   stdenvNoCC,
   _7zz,
   fetchurl,
-  nix-update-script,
+  writeShellScript,
+  coreutils,
+  curl,
+  xmlstarlet,
+  common-updater-scripts,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "proton-vpn";
-  version = "6.5.0";
+  version = "6.5.1";
 
   src = fetchurl {
-    url = "https://github.com/ProtonVPN/ios-mac-app/releases/download/mac%2F${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";
-    hash = "sha256-lB44pIA5AxdcYQ/iccWcqJDOrQkVLRVl0vy1HuPPl8o=";
+    url = "https://protonvpn.com/download/macos/${finalAttrs.version}/ProtonVPN_mac_v${finalAttrs.version}.dmg";
+    hash = "sha256-1QpJ8UxQsO+K1oqJ/JaF1WmbotT5LLTDQxcpG0JUNfg=";
   };
 
   __structuredAttrs = true;
@@ -31,15 +35,25 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "mac/(.*)"
-    ];
-  };
+  passthru.updateScript = writeShellScript "proton-vpn-update-script" ''
+    set -euo pipefail
+    export PATH="${
+      lib.makeBinPath [
+        curl
+        xmlstarlet
+        common-updater-scripts
+        coreutils
+      ]
+    }"
+
+    xml=$(curl -s "https://protonvpn.com/download/macos/updates/v5/sparkle.xml")
+
+    version=$(echo "$xml" | xmlstarlet sel -t -v '//enclosure/@sparkle:shortVersionString' | head -1)
+
+    update-source-version proton-vpn "$version" --file=./pkgs/by-name/pr/proton-vpn/darwin.nix
+  '';
 
   meta = meta // {
-    changelog = "https://github.com/ProtonVPN/ios-mac-app/releases/tag/mac%2F${finalAttrs.version}";
     platforms = [
       "x86_64-darwin"
       "aarch64-darwin"
