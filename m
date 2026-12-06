From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/18] freealut: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:12:56 +0000
Message-ID: <598343.patch.041300d52def@nixpkgs.nixlore.dev>
In-Reply-To: <598343@nixpkgs.nixlore.dev>
References: <598343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598343/commits/041300d52def228c4eaee734ede69fdb3c8d9b3f
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freealut/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/fr/freealut/package.nix b/pkgs/by-name/fr/freealut/package.nix
index 6ca129b98a5a..989e061abefe 100644
--- a/pkgs/by-name/fr/freealut/package.nix
+++ b/pkgs/by-name/fr/freealut/package.nix
@@ -15,12 +15,20 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "0kzlil6112x2429nw6mycmif8y6bxr2cwjcvp18vh6s7g63ymlb0";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
     openal
   ];
 
   passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
 
+  # freealut-config runs on the build platform
+  postFixup = ''
+    patchShebangs --build $out/bin/freealut-config
+  '';
+
   meta = {
     homepage = "https://openal.org/";
     description = "Free implementation of OpenAL's ALUT standard";
