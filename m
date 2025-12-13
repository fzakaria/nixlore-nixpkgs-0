From: "TANIGUCHI Kohei" <a.d.xvii.kal.mai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mas: 2.2.2 -> 4.1.0
Date: Sat, 13 Dec 2025 18:33:12 +0000
Message-ID: <470519.patch.b6dbdcafefa4@nixpkgs.nixlore.dev>
In-Reply-To: <470519@nixpkgs.nixlore.dev>
References: <470519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470519/commits/b6dbdcafefa4ee376d000124809737059792306f
X-GitHub-Login: cohei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mas/package.nix | 34 ++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ma/mas/package.nix b/pkgs/by-name/ma/mas/package.nix
index 0e3eed2b9bbf..f6d23f94f493 100644
--- a/pkgs/by-name/ma/mas/package.nix
+++ b/pkgs/by-name/ma/mas/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installShellFiles,
   libarchive,
   p7zip,
   testers,
@@ -10,14 +11,30 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "mas";
-  version = "2.2.2";
+  version = "4.1.0";
 
-  src = fetchurl {
-    url = "https://github.com/mas-cli/mas/releases/download/v${version}/mas-${version}.pkg";
-    hash = "sha256-v+tiD5ZMVFzeShyuOt8Ss3yw6p8VjopHaMimOQznL6o=";
-  };
+  src =
+    let
+      sources =
+        {
+          x86_64-darwin = {
+            arch = "x86_64";
+            hash = "sha256-9GkAV2gitqtZ7Ew/QVXDj3tDTbh5uwBxPtYdLSnucZE=";
+          };
+          aarch64-darwin = {
+            arch = "arm64";
+            hash = "sha256-8zaZOPOCyLHOFmHhviJXIy5SB5trqQM/MFHhB9ygilQ=";
+          };
+        }
+        .${stdenvNoCC.hostPlatform.system};
+    in
+    fetchurl {
+      url = "https://github.com/mas-cli/mas/releases/download/v${version}/mas-${version}-${sources.arch}.pkg";
+      inherit (sources) hash;
+    };
 
   nativeBuildInputs = [
+    installShellFiles
     libarchive
     p7zip
   ];
@@ -36,8 +53,11 @@ stdenvNoCC.mkDerivation rec {
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out/bin
-    cp mas $out/bin
+    install -Dm755 usr/local/opt/mas/bin/mas $out/bin/mas
+
+    installManPage usr/local/opt/mas/share/man/man1/mas.1
+    installShellCompletion --bash usr/local/opt/mas/etc/bash_completion.d/mas
+    installShellCompletion --fish usr/local/opt/mas/share/fish/vendor_completions.d/mas.fish
 
     runHook postInstall
   '';
