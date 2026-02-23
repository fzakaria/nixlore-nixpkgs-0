From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nrfutil: add darwin support
Date: Mon, 23 Feb 2026 14:24:13 +0000
Message-ID: <493341.patch.57e12d97050e@nixpkgs.nixlore.dev>
In-Reply-To: <493341@nixpkgs.nixlore.dev>
References: <493341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493341/commits/57e12d97050e8428cc69acf49d865b79751c4b8e
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
Assisted-by: openai/gpt-5.6-sol-fast via OpenCode
---
 pkgs/by-name/nr/nrfutil/package.nix | 28 ++++++++++++---
 pkgs/by-name/nr/nrfutil/source.nix  | 53 +++++++++++++++++++++++++++++
 pkgs/by-name/nr/nrfutil/update.sh   |  8 ++---
 3 files changed, 80 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/package.nix b/pkgs/by-name/nr/nrfutil/package.nix
index 19a0c847eaa7..412dffe648d5 100644
--- a/pkgs/by-name/nr/nrfutil/package.nix
+++ b/pkgs/by-name/nr/nrfutil/package.nix
@@ -53,16 +53,18 @@ let
             inherit (package) hash;
           };
 
-          nativeBuildInputs = [
+          nativeBuildInputs = lib.optionals (!stdenvNoCC.hostPlatform.isDarwin) [
             autoPatchelfHook
           ];
 
           buildInputs = [
+            libusb1
+            segger-jlink-headless
+          ]
+          ++ lib.optionals (!stdenvNoCC.hostPlatform.isDarwin) [
             xz
             zlib
-            libusb1
             gcc.cc.lib
-            segger-jlink-headless
           ];
 
           dontConfigure = true;
@@ -82,6 +84,12 @@ let
             versionCheckHook
           ];
 
+          # nrfutil tries to write a log file to $HOME/.nrfutil/logs/, which fails in sandbox
+          versionCheckKeepEnvironment = [ "HOME" ];
+          preVersionCheck = ''
+            export HOME=$(mktemp -d)
+          '';
+
           meta = sharedMeta // {
             mainProgram = name;
           };
@@ -114,8 +122,18 @@ symlinkJoin {
           ''--prefix PATH : "$out/bin"''
           ''--prefix PATH : "$out"/lib/nrfutil-npm''
           ''--prefix PATH : "$out"/lib/nrfutil-nrf5sdk-tools''
-          "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libusb1 ]}"
-          "--set NRF_JLINK_DLL_PATH '${segger-jlink-headless}'/lib/libjlinkarm.so"
+          (
+            if stdenvNoCC.hostPlatform.isDarwin then
+              "--prefix DYLD_LIBRARY_PATH : ${lib.makeLibraryPath [ libusb1 ]}"
+            else
+              "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libusb1 ]}"
+          )
+          (
+            if stdenvNoCC.hostPlatform.isDarwin then
+              "--set NRF_JLINK_DLL_PATH ${segger-jlink-headless}/Applications/SEGGER/JLink/libjlinkarm.dylib"
+            else
+              "--set NRF_JLINK_DLL_PATH ${segger-jlink-headless}/lib/libjlinkarm.so"
+          )
           ''--set NRFUTIL_BLE_SNIFFER_SHIM_BIN_ENV "$out"/lib/nrfutil-ble-sniffer/wireshark-shim''
           ''--set NRFUTIL_BLE_SNIFFER_HCI_SHIM_BIN_ENV "$out"/lib/nrfutil-ble-sniffer/wireshark-hci-shim''
         ]
diff --git a/pkgs/by-name/nr/nrfutil/source.nix b/pkgs/by-name/nr/nrfutil/source.nix
index e5663ff78268..2f7b02404d54 100644
--- a/pkgs/by-name/nr/nrfutil/source.nix
+++ b/pkgs/by-name/nr/nrfutil/source.nix
@@ -1,4 +1,57 @@
 {
+  aarch64-darwin = {
+    triplet = "aarch64-apple-darwin";
+    packages = {
+      nrfutil = {
+        version = "8.1.1";
+        hash = "sha256-uUSviI9sPRA4geccGTEe89uBU4vnPSjP+3Y5RM1oieM=";
+      };
+      nrfutil-91 = {
+        version = "0.5.0";
+        hash = "sha256-eRYmwolAW/k0nggSDvbQhU3AfOdNlfs7pMDUQBYgWjQ=";
+      };
+      nrfutil-ble-sniffer = {
+        version = "0.16.2";
+        hash = "sha256-NRdEzjfBV5SSMxzc5LCaSSGTwp5Lyd8G7aI8OKTwlaA=";
+      };
+      nrfutil-completion = {
+        version = "1.5.0";
+        hash = "sha256-8+HJUSgmGIDPztlLM3BPLQROeurgKMxZ4iPtGQJtkUI=";
+      };
+      nrfutil-device = {
+        version = "2.15.1";
+        hash = "sha256-goLcorkaAYnHkUd5elLt0irLvDwnqFWUJR0nBkXGEFQ=";
+      };
+      nrfutil-mcu-manager = {
+        version = "0.8.0";
+        hash = "sha256-1mKoXw5i/++6aUexmLml+S/Qp5KbqO5GXuDbUFJcA+4=";
+      };
+      nrfutil-npm = {
+        version = "0.3.1";
+        hash = "sha256-tyUQkzCCho6Y5sulwdKGMEazuWxeS2nQid4aOolHbNE=";
+      };
+      nrfutil-nrf5sdk-tools = {
+        version = "1.1.0";
+        hash = "sha256-TbGmQ8Nu/n4YmikQ8ND7aWCEjWvD53jZqIFcEknKQFo=";
+      };
+      nrfutil-sdk-manager = {
+        version = "1.8.0";
+        hash = "sha256-sHAwJmtoISbmJmSnl3Am+10/ulIRw5x4aVIFYpBy734=";
+      };
+      nrfutil-suit = {
+        version = "0.9.0";
+        hash = "sha256-G7/WhtkxQgr1yzFVz+mlx+zwn8cgEepGRQZcJadAkOY=";
+      };
+      nrfutil-toolchain-manager = {
+        version = "0.15.0";
+        hash = "sha256-lVdvEj5Z2O5QhtRkbOSnVVP5dzJE9S34tMVE1O32sO0=";
+      };
+      nrfutil-trace = {
+        version = "4.0.1";
+        hash = "sha256-gAqBw/EsLu1JMuq2IRVhYYfDRw8byldFY6MxNfs29Gc=";
+      };
+    };
+  };
   aarch64-linux = {
     triplet = "aarch64-unknown-linux-gnu";
     packages = {
diff --git a/pkgs/by-name/nr/nrfutil/update.sh b/pkgs/by-name/nr/nrfutil/update.sh
index c8329f892aec..4812e66f8d4b 100755
--- a/pkgs/by-name/nr/nrfutil/update.sh
+++ b/pkgs/by-name/nr/nrfutil/update.sh
@@ -14,10 +14,10 @@ declare -A versions
 declare -A hashes
 declare -a packages
 
-architectures["x86_64-linux"]="x86_64-unknown-linux-gnu"
+# same ordering as 'source.nix'
+architectures["aarch64-darwin"]="aarch64-apple-darwin"
 architectures["aarch64-linux"]="aarch64-unknown-linux-gnu"
-# NOTE: segger-jlink is not yet packaged for darwin
-# architectures["aarch64-darwin"]="aarch64-apple-darwin"
+architectures["x86_64-linux"]="x86_64-unknown-linux-gnu"
 
 packages=(
     "nrfutil"
@@ -52,7 +52,7 @@ done
 
 {
     printf "{\n"
-    for a in "${!architectures[@]}"; do
+    for a in $(printf "%s\n" "${!architectures[@]}" | sort); do
         printf "  %s = {\n" "$a"
         printf "    triplet = \"%s\";\n" "${architectures["${a}"]}"
         printf "    packages = {\n"
