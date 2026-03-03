From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opus-tools: add versionCheckHook for opusenc
Date: Tue, 03 Mar 2026 19:59:36 +0000
Message-ID: <496318.patch.249cbe133300@nixpkgs.nixlore.dev>
In-Reply-To: <496318@nixpkgs.nixlore.dev>
References: <496318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496318/commits/249cbe13330004fde0b27974db178b911848c30a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opus-tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/op/opus-tools/package.nix b/pkgs/by-name/op/opus-tools/package.nix
index 398b6cf67942..bc3777f9d541 100644
--- a/pkgs/by-name/op/opus-tools/package.nix
+++ b/pkgs/by-name/op/opus-tools/package.nix
@@ -8,6 +8,7 @@
   flac,
   opusfile,
   libopusenc,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,6 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     libopusenc
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/opusenc";
+
   meta = {
     description = "Tools to work with opus encoded audio streams";
     homepage = "https://www.opus-codec.org/";
