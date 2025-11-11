From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fastmail-desktop: fix update script
Date: Tue, 11 Nov 2025 01:02:30 +0000
Message-ID: <460527.patch.f44657240cfd@nixpkgs.nixlore.dev>
In-Reply-To: <460527@nixpkgs.nixlore.dev>
References: <460527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460527/commits/f44657240cfd912f6b0890cd89a9ed13e3f37441
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastmail-desktop/darwin.nix  | 4 ++++
 pkgs/by-name/fa/fastmail-desktop/sources.nix | 3 +--
 pkgs/by-name/fa/fastmail-desktop/update.sh   | 3 +--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fa/fastmail-desktop/darwin.nix b/pkgs/by-name/fa/fastmail-desktop/darwin.nix
index 6e815849081c..3e0d58bda7c4 100644
--- a/pkgs/by-name/fa/fastmail-desktop/darwin.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/darwin.nix
@@ -5,6 +5,7 @@
   passthru,
   meta,
   stdenvNoCC,
+  unzip,
 }:
 stdenvNoCC.mkDerivation {
   inherit
@@ -15,6 +16,9 @@ stdenvNoCC.mkDerivation {
     meta
     ;
 
+  sourceRoot = ".";
+  nativeBuildInputs = [ unzip ];
+
   installPhase = ''
     mkdir -p $out/Applications
     cp -R Fastmail.app $out/Applications/
diff --git a/pkgs/by-name/fa/fastmail-desktop/sources.nix b/pkgs/by-name/fa/fastmail-desktop/sources.nix
index da373f653e94..e8e4d0cddc8d 100644
--- a/pkgs/by-name/fa/fastmail-desktop/sources.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/sources.nix
@@ -4,10 +4,9 @@
 {
   aarch64-darwin = {
     version = "1.0.3";
-    src = fetchzip {
+    src = fetchurl {
       url = "https://dl.fastmailcdn.com/desktop/production/mac/arm64/Fastmail-1.0.3-arm64-mac.zip";
       hash = "sha512-lqJj0tTwOJx1jzzXtlKOOduUEtSgVHpQCM5WkbXjmOh2OejLRcdJ1Y9CxvZJGSPBGWrErKzytMOB8QmJ1BkIdw==";
-      stripRoot = false;
     };
   };
   x86_64-linux = {
diff --git a/pkgs/by-name/fa/fastmail-desktop/update.sh b/pkgs/by-name/fa/fastmail-desktop/update.sh
index 52c07e300a96..c21c13c3fe7a 100755
--- a/pkgs/by-name/fa/fastmail-desktop/update.sh
+++ b/pkgs/by-name/fa/fastmail-desktop/update.sh
@@ -24,10 +24,9 @@ cat >sources.nix <<EOF
 {
   aarch64-darwin = {
     version = "$aarch64_darwin_version";
-    src = fetchzip {
+    src = fetchurl {
       url = "$aarch64_darwin_url";
       hash = "$aarch64_darwin_hash";
-      stripRoot = false;
     };
   };
   x86_64-linux = {
