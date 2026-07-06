From: "Tyce Herrman" <Tyce.Herrman@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] age-plugin-se: 0.1.4 -> 0.2.1
Date: Mon, 06 Jul 2026 23:33:03 +0000
Message-ID: <539100.patch.9518dc43b437@nixpkgs.nixlore.dev>
In-Reply-To: <539100@nixpkgs.nixlore.dev>
References: <539100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539100/commits/9518dc43b437690069a700ffda90873101c97b44
X-GitHub-Login: TyceHerrman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-5)
---
 pkgs/by-name/ag/age-plugin-se/package.nix | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ag/age-plugin-se/package.nix b/pkgs/by-name/ag/age-plugin-se/package.nix
index 54fc939d053a..f15699e2ddde 100644
--- a/pkgs/by-name/ag/age-plugin-se/package.nix
+++ b/pkgs/by-name/ag/age-plugin-se/package.nix
@@ -12,13 +12,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "age-plugin-se";
-  version = "0.1.4";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "remko";
     repo = "age-plugin-se";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sg73DzlW4aXNbIIePZox4JkF10OfsMtPw0q/0DWwgDk=";
+    hash = "sha256-ga9EYfvscXf8VHSptjgnjaeZT+D/69PAr/s53JOHG20=";
   };
 
   nativeBuildInputs = [
@@ -36,16 +36,26 @@ stdenv.mkDerivation (finalAttrs: {
       swift-crypto = fetchFromGitHub {
         owner = "apple";
         repo = "swift-crypto";
-        # FIXME: Update to a newer version once https://github.com/NixOS/nixpkgs/issues/343210 is fixed
-        # This is the last version to support swift tools 5.8 which is newest version supported by nixpkgs:
-        # https://github.com/apple/swift-crypto/commit/35703579f63c2518fc929a1ce49805ba6134137c
         tag = "3.7.1";
         hash = "sha256-zxmHxTryAezgqU5qjXlFFThJlfUsPxb1KRBan4DSm9A=";
       };
     in
     ''
+      ${lib.optionalString (lib.versionAtLeast swift.version "6") ''
+        echo "age-plugin-se still applies patch-package-swift-legacy; remove or revisit this patch now that nixpkgs Swift is 6+."
+        exit 1
+      ''}
+      make patch-package-swift-legacy
       ln -s ${swift-crypto} swift-crypto
       substituteInPlace Package.swift --replace-fail 'url: "https://github.com/apple/swift-crypto.git"' 'path: "./swift-crypto"), //'
+      ${lib.optionalString stdenv.hostPlatform.isLinux ''
+        # Swift 5.10.1's corelibs Foundation lacks Date.ISO8601Format().
+        # Remove this substitution once the upstream fallback is released:
+        # https://github.com/remko/age-plugin-se/issues/20
+        substituteInPlace Sources/Plugin.swift --replace-fail \
+          'let createdAt = now.ISO8601Format()' \
+          'let createdAt = ISO8601DateFormatter().string(from: now)'
+      ''}
     '';
 
   makeFlags = [
