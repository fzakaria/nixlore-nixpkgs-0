From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steamvr-linux-fixes: 0.1.4 -> 0.2.1
Date: Thu, 19 Nov 2026 10:56:04 +0000
Message-ID: <590353.patch.c55a2db36ff8@nixpkgs.nixlore.dev>
In-Reply-To: <590353@nixpkgs.nixlore.dev>
References: <590353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590353/commits/c55a2db36ff8bcbc28d8f9ce79990c3abf123f8e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../st/steamvr-linux-fixes/package.nix        | 22 +++++--------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
index 71dbe720f0cb..3cd05e43927b 100644
--- a/pkgs/by-name/st/steamvr-linux-fixes/package.nix
+++ b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "steamvr-linux-fixes";
-  version = "0.1.4";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "BnuuySolutions";
     repo = "SteamVRLinuxFixes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Zvk7I4df+Y8FsnkNLZ+h3SsdFK9BL35TCJgsSk/G58U=";
+    hash = "sha256-Ls8pP/PDh3Zn2BQv+D/XCUAzFCV6NqlBm1TOSs/tQgo=";
 
     fetchSubmodules = true;
   };
@@ -29,27 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
     vulkan-loader
   ];
 
-  env.NIX_CFLAGS_LINK = "-Wl,-z,noexecstack";
-
   cmakeFlags = [
     (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_DISTORM" "${python3Packages.distorm3.src}")
   ];
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm755 libsteamvr_linux_fixes.so -t $out/lib
-
-    layerJson="$out/share/vulkan/implicit_layer.d/VkLayer_steamvr_linux_fixes.json"
-
-    install -Dm644 "$src/VkLayer_steamvr_linux_fixes.json" "$layerJson"
-
-    substituteInPlace "$layerJson" \
+  postInstall = ''
+    substituteInPlace $out/share/vulkan/implicit_layer.d/VkLayer_steamvr_linux_fixes.json \
       --replace-fail \
-        '"library_path": "./libsteamvr_linux_fixes.so"' \
+        '"library_path": "../../../lib/libsteamvr_linux_fixes.so"' \
         '"library_path": "'"$out"'/lib/libsteamvr_linux_fixes.so"'
-
-    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
