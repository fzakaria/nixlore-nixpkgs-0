From: "Nikita Morozov" <nikitwww@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmstudio: add linux-aarch64 package
Date: Wed, 18 Feb 2026 23:20:44 +0000
Message-ID: <491906.patch.f84179233f86@nixpkgs.nixlore.dev>
In-Reply-To: <491906@nixpkgs.nixlore.dev>
References: <491906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491906/commits/f84179233f869a580e53e3cda40d4cf9831b50d2
X-GitHub-Login: NikitosKey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmstudio/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lm/lmstudio/package.nix b/pkgs/by-name/lm/lmstudio/package.nix
index eeed9c1ac5fa..9cfc220a69e2 100644
--- a/pkgs/by-name/lm/lmstudio/package.nix
+++ b/pkgs/by-name/lm/lmstudio/package.nix
@@ -7,6 +7,8 @@
 let
   pname = "lmstudio";
 
+  version_aarch64-linux = "0.4.5-2";
+  hash_aarch64-linux = "sha256-BeF9FNMde9RW2icdq07zkWQafge7ViWKvR+xupRIdjE=";
   version_aarch64-darwin = "0.4.5-2";
   hash_aarch64-darwin = "sha256-mSszzDsoXv2D9Ky3K/P2Nn/mixq3HzGMonS1I4mz5+s=";
   version_x86_64-linux = "0.4.5-2";
@@ -20,12 +22,13 @@ let
     maintainers = with lib.maintainers; [ crertel ];
     platforms = [
       "x86_64-linux"
+      "aarch64-linux"
       "aarch64-darwin"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
 in
-if stdenv.hostPlatform.isDarwin then
+if stdenv.hostPlatform.system == "aarch64-darwin" then
   callPackage ./darwin.nix {
     inherit pname meta;
     passthru.updateScript = ./update.sh;
@@ -35,6 +38,16 @@ if stdenv.hostPlatform.isDarwin then
         or "https://installers.lmstudio.ai/darwin/arm64/${version_aarch64-darwin}/LM-Studio-${version_aarch64-darwin}-arm64.dmg";
     hash = args.hash or hash_aarch64-darwin;
   }
+else if stdenv.hostPlatform.system == "aarch64-linux" then
+  callPackage ./linux.nix {
+    inherit pname meta;
+    passthru.updateScript = ./update.sh;
+    version = version_aarch64-linux;
+    url =
+      args.url
+        or "https://installers.lmstudio.ai/linux/arm64/${version_aarch64-linux}/LM-Studio-${version_aarch64-linux}-arm64.AppImage";
+    hash = args.hash or hash_aarch64-linux;
+  }
 else
   callPackage ./linux.nix {
     inherit pname meta;
