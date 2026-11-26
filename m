From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portaudio: enable structuredAttrs, add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 13:03:48 +0000
Message-ID: <593611.patch.ecdff9442059@nixpkgs.nixlore.dev>
In-Reply-To: <593611@nixpkgs.nixlore.dev>
References: <593611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593611/commits/ecdff9442059f1bdf5c6e291d91241020e163369
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portaudio/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 0da5ab231b15..8262d3c626d3 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -6,6 +6,7 @@
   libjack2,
   pkg-config,
   which,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -66,9 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
+    pkgConfigModules = [
+      "portaudio-2.0"
+      "portaudiocpp"
+    ];
   };
 
+  __structuredAttrs = true;
+
   passthru = {
     api_version = 19;
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 })
