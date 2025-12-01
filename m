From: "JasperSurmont" <jasper@surmont.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bolt-launcher: 0.20.0 -> 0.20.6
Date: Mon, 01 Dec 2025 20:56:56 +0000
Message-ID: <466944.patch.1ca4f521dd58@nixpkgs.nixlore.dev>
In-Reply-To: <466944@nixpkgs.nixlore.dev>
References: <466944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466944/commits/1ca4f521dd58d6125f59ccfa6cacc31bd6696fcd
X-GitHub-Login: JasperSurmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 26 +++++++++++++----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 81f60521132d..c7ec6d86a1dd 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -23,34 +23,38 @@
   enableRS3 ? false,
 }:
 let
-  cef = cef-binary.override {
-    version = "126.2.18";
-    gitRevision = "3647d39";
-    chromiumVersion = "126.0.6478.183";
+  cef = cef-binary.overrideAttrs (oldAttrs: {
+    version = "141.0.7";
+    __intentionallyOverridingVersion = true; # `cef-binary` uses the overridden `srcHash` values in its source FOD
+    gitRevision = "a5714cc";
+    chromiumVersion = "141.0.7390.108";
 
-    srcHashes = {
-      aarch64-linux = "sha256-Ni5aEbI+WuMnbT8gPWMONN5NkTySw7xJvnM6U44Njao=";
-      x86_64-linux = "sha256-YwND4zsndvmygJxwmrCvaFuxjJO704b6aDVSJqpEOKc=";
-    };
-  };
+    srcHash =
+      {
+        aarch64-linux = "sha256-2A0hVzUVMBemhjnFE/CrKs4CU96Qkxy8S/SieaEJjwE=";
+        x86_64-linux = "sha256-tZzUxeXxbYP8YfIQLbiSyihPcjZM9cd2Ad8gGCSvdGk=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
+  });
 in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.20.0";
+    version = "0.20.6";
 
     src = fetchFromGitHub {
       owner = "AdamCake";
       repo = "bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-Gh1xaYAysZshEGzljnEYJuK8Mv4cwSWH1W4rEu2F/0s=";
+      hash = "sha256-m0s+RNoHJ//HGTZ3zU+sW+MXM1/GcQbMbBmAJfy47W0=";
     };
 
     nativeBuildInputs = [
       cmake
       ninja
       luajit
+      pkg-config
       makeWrapper
       copyDesktopItems
       pkg-config
