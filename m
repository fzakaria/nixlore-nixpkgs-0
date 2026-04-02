From: "Joanes Grandjean" <jo@swissisland.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] octobot: corrected structure with treefmt
Date: Thu, 02 Apr 2026 10:03:17 +0000
Message-ID: <505971.patch.67077ec9e29b@nixpkgs.nixlore.dev>
In-Reply-To: <505971@nixpkgs.nixlore.dev>
References: <505971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505971/commits/67077ec9e29b63f897da846628c8d64302c9d102
X-GitHub-Login: grandjeanlab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octobot/package.nix | 90 +++++++++++++++--------------
 1 file changed, 48 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/oc/octobot/package.nix b/pkgs/by-name/oc/octobot/package.nix
index 996ca34e5a6a..815a50ff4fc4 100644
--- a/pkgs/by-name/oc/octobot/package.nix
+++ b/pkgs/by-name/oc/octobot/package.nix
@@ -5,53 +5,59 @@
   autoPatchelfHook,
   zlib,
   openssl,
-}: let
+}:
+let
   # Architecture-specific configuration
   archConfig =
-    if stdenv.hostPlatform.isAarch64
-    then {
-      arch = "arm64";
-      sha256 = "02gjj65pn4yc3nxvj0w71466q17an4bfmd4nq3m1ca9r2cgkpbwy";
-    }
-    else if stdenv.hostPlatform.isx86_64
-    then {
-      arch = "x64";
-      sha256 = "nDXWD1jzJtsFT+W8EAs3k+17s/15ZtgDbNqA2Pe2Ed4=";
-    }
-    else throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
+    if stdenv.hostPlatform.isAarch64 then
+      {
+        arch = "arm64";
+        sha256 = "02gjj65pn4yc3nxvj0w71466q17an4bfmd4nq3m1ca9r2cgkpbwy";
+      }
+    else if stdenv.hostPlatform.isx86_64 then
+      {
+        arch = "x64";
+        sha256 = "nDXWD1jzJtsFT+W8EAs3k+17s/15ZtgDbNqA2Pe2Ed4=";
+      }
+    else
+      throw "Unsupported architecture: ${stdenv.hostPlatform.system}";
 in
-  stdenv.mkDerivation (finalAttrs: {
-    pname = "OctoBot";
-    version = "2.1.1";
+stdenv.mkDerivation (finalAttrs: {
+  pname = "OctoBot";
+  version = "2.1.1";
 
-    src = fetchurl {
-      url = "https://github.com/Drakkar-Software/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_linux_${archConfig.arch}";
-      sha256 = archConfig.sha256;
-    };
+  src = fetchurl {
+    url = "https://github.com/Drakkar-Software/${finalAttrs.pname}/releases/download/${finalAttrs.version}/${finalAttrs.pname}_linux_${archConfig.arch}";
+    sha256 = archConfig.sha256;
+  };
 
-    dontUnpack = true;
+  dontUnpack = true;
 
-    nativeBuildInputs = [
-      autoPatchelfHook # Automatically setup the loader, and do the magic
-    ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
 
-    buildInputs = [
-      openssl # <- provides libssl + libcrypto
-      zlib # <- your dependency
-    ];
-    installPhase = ''
-      ls $src
-      mkdir -p $out/bin
-      cp $src $out/bin/${finalAttrs.pname}
-      chmod +x $out/bin/${finalAttrs.pname}
-    '';
+  buildInputs = [
+    openssl
+    zlib
+  ];
 
-    meta = {
-      changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
-      description = "Octobot is a powerful open-source cryptocurrency trading robot.";
-      homepage = "https://www.octobot.cloud";
-      license = lib.licenses.gpl3;
-      mainProgram = "OctoBot";
-      platforms = ["x86_64-linux" "aarch64-linux"];
-    };
-  })
+  installPhase = ''
+    ls $src
+    mkdir -p $out/bin
+    cp $src $out/bin/${finalAttrs.pname}
+    chmod +x $out/bin/${finalAttrs.pname}
+  '';
+
+  meta = {
+    changelog = "https://github.com/Drakkar-Software/OctoBot/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Octobot is a powerful open-source cryptocurrency trading robot.";
+    homepage = "https://www.octobot.cloud";
+    license = lib.licenses.gpl3;
+    mainProgram = "OctoBot";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+  };
+})
