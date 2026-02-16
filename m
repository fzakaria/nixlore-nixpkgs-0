From: "LeFaucheur0769" <90474269+LeFaucheur0769@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update package.nix
Date: Mon, 16 Feb 2026 13:51:55 +0000
Message-ID: <491042.patch.ac810d4eaac7@nixpkgs.nixlore.dev>
In-Reply-To: <491042@nixpkgs.nixlore.dev>
References: <491042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491042/commits/ac810d4eaac77d1833b95f0337d6fb2a85359773
X-GitHub-Login: LeFaucheur0769
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfetch/package.nix | 52 ++++++---------------------
 1 file changed, 10 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/ru/rustfetch/package.nix b/pkgs/by-name/ru/rustfetch/package.nix
index caf03d613690..eb73c658ffa3 100644
--- a/pkgs/by-name/ru/rustfetch/package.nix
+++ b/pkgs/by-name/ru/rustfetch/package.nix
@@ -1,51 +1,19 @@
 {
   lib,
-  stdenv,
-  fetchzip,
+  fetchFromGitHub,
+  rustPlatform,
 }:
-
-let
-  platformMap = {
-    x86_64-linux = "rustfetch-x86_64-unknown-linux-gnu.tar.gz";
-    aarch64-linux = "rustfetch-aarch64-unknown-linux-gnu.tar.gz";
-    x86_64-darwin = "rustfetch-x86_64-apple-darwin.tar.gz";
-    aarch64-darwin = "rustfetch-aarch64-apple-darwin.tar.gz";
-  };
-
-  filename =
-    platformMap.${stdenv.hostPlatform.system}
-      or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  hashMap = {
-    x86_64-linux = "sha256-STjjBXKt34ws3m8y38wwNwwiW2mZSufSFf22rQ9ywX4=";
-    aarch64-linux = "sha256-G9v/hdoT2kPKB/AF4gSoSoaO/YLH6hxMxX0v4gohqzU=";
-    x86_64-darwin = "sha256-fM4xJv/qcNS1u4W0u2u0ukr4suA3tEsQe0K70xBGeHk=";
-    aarch64-darwin = "sha256-xMTHvro2YkciR99oTQElH+43dmbPfyYjK3Bw1SZigns=";
-  };
-
-  fileHash =
-    hashMap.${stdenv.hostPlatform.system}
-      or (throw "No hash defined for system: ${stdenv.hostPlatform.system}");
-in
-
-stdenv.mkDerivation rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfetch";
   version = "0.2.0";
 
-  src = fetchzip {
-    url = "https://github.com/lemuray/rustfetch/releases/download/v${version}/${filename}";
-    hash = fileHash;
+  src = fetchFromGitHub {
+    owner = "lemuray";
+    repo = "rustfetch";
+    tag = finalAttrs.version;
+    hash = "sha256-gyWnahj1A+iXUQlQ1O1H1u7K5euYQOld9qWm99Vjaeg=";
   };
-
-  dontBuild = true;
-  dontConfigure = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/bin
-    cp rustfetch $out/bin/
-    runHook postInstall
-  '';
+  cargoHash = "sha256-9atn5qyBDy4P6iUoHFhg+TV6Ur71fiah4oTJbBMeEy4=";
 
   meta = {
     description = "A CLI tool designed to fetch system information in the fastest and safest way possible";
@@ -60,4 +28,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ LeFaucheur0769 ];
     mainProgram = "rustfetch";
   };
-}
+})
