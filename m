From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linja-sike: update source
Date: Fri, 01 May 2026 22:39:24 +0000
Message-ID: <515643.patch.6bc5caf0eecb@nixpkgs.nixlore.dev>
In-Reply-To: <515643@nixpkgs.nixlore.dev>
References: <515643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515643/commits/6bc5caf0eecb0822c2c916ee393a71e62915328d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linja-sike/package.nix | 29 +++++++++++++++++---------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/li/linja-sike/package.nix b/pkgs/by-name/li/linja-sike/package.nix
index 0bbb4f801bc7..d92f4ce44ee9 100644
--- a/pkgs/by-name/li/linja-sike/package.nix
+++ b/pkgs/by-name/li/linja-sike/package.nix
@@ -1,23 +1,32 @@
-{ lib, fetchurl }:
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  installFonts,
+}:
 
-fetchurl {
+stdenvNoCC.mkDerivation {
   pname = "linja-sike";
   version = "5.0";
 
-  url = "https://wyub.github.io/tokipona/linja-sike-5.otf";
+  src = fetchurl {
+    url = "https://lipamanka.gay/linja-sike-5.otf";
+    hash = "sha256-TJcKIK6byBb9/zyoKHTmhMpOGwHYG/ZPmm72huSO/Yo=";
+  };
+
+  dontUnpack = true;
+
+  __structuredAttrs = true;
+
+  stripDeps = true;
 
-  downloadToTemp = true;
-  recursiveHash = true;
-  postFetch = ''
-    install -D $downloadedFile $out/share/fonts/opentype/linja-sike.otf
-  '';
+  postPatch = "cp $src linja-sike-5.otf";
 
-  sha256 = "sha256-LkjG1Oao/LqKwI+eRZPzShTh7lz5DkooltXm7vxZC9w=";
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Extensive sitelen pona font by lipamanka";
     homepage = "https://docs.google.com/document/d/1d8kUIAVlB-JNgK3LWr_zVCuUOZTh2hF7CfC6xQgxsBs/edit?usp=sharing";
-    downloadPage = "https://wyub.github.io/tokipona/linjasike";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ somasis ];
