From: "ritishDas" <ritishdas116@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] add-astm
Date: Sun, 16 Nov 2025 17:38:49 +0000
Message-ID: <462308.patch.0c2e193fc31c@nixpkgs.nixlore.dev>
In-Reply-To: <462308@nixpkgs.nixlore.dev>
References: <462308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462308/commits/0c2e193fc31c0d5296bde9b3c27f6f43a67b647a
X-GitHub-Login: ritishDas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/astm/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/as/astm/package.nix b/pkgs/by-name/as/astm/package.nix
index ea651f41f79f..197c42663fb5 100644
--- a/pkgs/by-name/as/astm/package.nix
+++ b/pkgs/by-name/as/astm/package.nix
@@ -3,6 +3,7 @@
   lib,
   nlohmann_json,
   fetchFromGitHub,
+  installShellFiles,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -16,21 +17,27 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZBg2MHAD5CVzaG4kwO447I78x/ZZKoJw/6ZFYp5EW9w=";
   };
 
-  nativeBuildInputs = [ stdenv.cc ];
+  nativeBuildInputs = [
+    installShellFiles
+  ];
   buildInputs = [ nlohmann_json ];
 
   buildPhase = ''
-      mkdir -p build
-    $CXX -std=c++17 -O2 astm.cpp -o build/astm
+    runHook preBuild
+    $CXX -std=c++17 -O2 astm.cpp -o astm
+    runHook postBuild
   '';
 
   installPhase = ''
-    mkdir -p $out/bin
-    install -m755 build/astm $out/bin/
+    runHook preInstall
 
-    mkdir -p $out/share/bash-completion/completions
-    install -m644 completions/astm.bash \
-      $out/share/bash-completion/completions/astm
+    install -Dm755 astm $out/bin/astm
+
+    # recommended helper for completions
+    installShellCompletion \
+      --bash completions/astm.bash
+
+    runHook postInstall
   '';
 
   meta = {
