From: "samoht9277" <totobighouse@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] ethrex-bin: init at 3.0.0 (Ethereum execution client)
Date: Wed, 15 Oct 2025 17:40:49 +0000
Message-ID: <452323.patch.e065824615e1@nixpkgs.nixlore.dev>
In-Reply-To: <452323@nixpkgs.nixlore.dev>
References: <452323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452323/commits/e065824615e11ffbff503048a72accfa8956a84a
X-GitHub-Login: samoht9277
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 10 +++++
 pkgs/by-name/et/ethrex-bin/package.nix | 60 ++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/et/ethrex-bin/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index df4562d252b1..f19e0b736253 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13677,6 +13677,11 @@
     github = "kkoniuszy";
     githubId = 120419423;
   };
+  klaus933 = {
+    name = "Klaus Lungwitz";
+    github = "klaus993";
+    githubId = 18153834;
+  };
   klchen0112 = {
     name = "klchen0112";
     email = "klchen0112@gmail.com";
@@ -22907,6 +22912,11 @@
     githubId = 12882091;
     name = "Sam L. Yes";
   };
+  samoht9277 = {
+    name = "Tomas Casagrande";
+    github = "samoht9277";
+    githubId = 53660242;
+  };
   samrose = {
     email = "samuel.rose@gmail.com";
     github = "samrose";
diff --git a/pkgs/by-name/et/ethrex-bin/package.nix b/pkgs/by-name/et/ethrex-bin/package.nix
new file mode 100644
index 000000000000..1de9dca5d37c
--- /dev/null
+++ b/pkgs/by-name/et/ethrex-bin/package.nix
@@ -0,0 +1,60 @@
+{ lib, stdenvNoCC, fetchurl }:
+
+let
+  version = "3.0.0";
+
+  urls = {
+    "x86_64-linux" = {
+      plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_x86_64";
+    };
+    "aarch64-linux" = {
+      plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-linux_aarch64";
+    };
+    "aarch64-darwin" = {
+      plain = "https://github.com/lambdaclass/ethrex/releases/download/v${version}/ethrex-macos_aarch64";
+    };
+  };
+
+  hashes = {
+    "x86_64-linux".plain   = "sha256-Vg6jwBj5jrSAsb7nn04G/HEKhQyX8sICjmmPMpkIHTI=";
+    "aarch64-linux".plain  = "sha256-8ML5R6EvvYbnfxCRG5mqgNqY/vkl1iEOdoEHKF4BaX8=";
+    "aarch64-darwin".plain = "sha256-dMoRtiJOCLV2B4coLrSLkYdEkTKsvbJGzmv049UpBhY=";
+  };
+
+  sys = stdenvNoCC.hostPlatform.system;
+
+  _ = if !(lib.hasAttr sys urls) then
+        throw "ethrex-bin ${version}: platform ${sys} not supported (supported: ${builtins.concatStringsSep ", " (builtins.attrNames urls)})"
+      else null;
+
+  srcUrl  = urls.${sys}.plain;
+  srcHash = hashes.${sys}.plain;
+
+in
+stdenvNoCC.mkDerivation rec {
+  pname = "ethrex-bin";
+  inherit version;
+
+  src = fetchurl { url = srcUrl; sha256 = srcHash; };
+  dontUnpack = true;
+
+  installPhase = ''
+    install -Dm755 "$src" "$out/bin/ethrex"
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    "$out/bin/ethrex" --version >/dev/null
+  '';
+
+  meta = with lib; {
+    description = "A lightweight, performant, and modular Ethereum execution client powering next-gen L1 and L2 solutions.";
+    homepage = "https://ethrex.xyz/";
+    license = licenses.asl20;
+    mainProgram = "ethrex";
+    platforms = builtins.attrNames urls;
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    changelog = "https://github.com/lambdaclass/ethrex/releases/tag/v${version}";
+    maintainers = with maintainers; [ samoht9277 klaus993 ];
+  };
+}
