From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s5: 0.1.15 -> 0.2.0
Date: Fri, 05 Sep 2025 11:47:53 +0000
Message-ID: <440401.patch.19279b2459d0@nixpkgs.nixlore.dev>
In-Reply-To: <440401@nixpkgs.nixlore.dev>
References: <440401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440401/commits/19279b2459d031e3553271f6f8f09fbbd826b930
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/s5/s5/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/s5/s5/package.nix b/pkgs/by-name/s5/s5/package.nix
index c78bff131861..e8e5c46a11cc 100644
--- a/pkgs/by-name/s5/s5/package.nix
+++ b/pkgs/by-name/s5/s5/package.nix
@@ -2,29 +2,36 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  versionCheckHook,
 }:
 
 buildGoModule rec {
   pname = "s5";
-  version = "0.1.15";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "mvisonneau";
     repo = "s5";
     rev = "v${version}";
-    hash = "sha256-QQMnzDRWdW0awwNx2vqtzrOW9Ua7EmJ9YFznQoK33J0=";
+    hash = "sha256-aNNf7ntGg2A84jD6UeoF4gFv8S/FonbIhV3ZOd/P4bw=";
   };
 
-  vendorHash = "sha256-axcZ4XzgsPVU9at/g3WS8Hv92P2hmZRb+tUfw+h9iH0=";
+  vendorHash = "sha256-NmnYv0yAHmlOY9UK7GQtb5e9DwbyEbqQ2O6cpqkwtww=";
 
   subPackages = [ "cmd/s5" ];
 
   ldflags = [
-    "-X main.version=v${version}"
+    "-X github.com/mvisonneau/s5/internal/app.Version=v${version}"
   ];
 
   doCheck = true;
 
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgramArg = "--version";
+
   meta = with lib; {
     description = "Cipher/decipher text within a file";
     mainProgram = "s5";
