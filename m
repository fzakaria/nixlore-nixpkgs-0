From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nlohmann_json: add pkgConfigModules/testMetaPkgConfig
Date: Tue, 24 Nov 2026 12:05:00 +0000
Message-ID: <592542.patch.32b25ab520f4@nixpkgs.nixlore.dev>
In-Reply-To: <592542@nixpkgs.nixlore.dev>
References: <592542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592542/commits/32b25ab520f442e8563e9d521db39cf578970f9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nl/nlohmann_json/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/nl/nlohmann_json/package.nix b/pkgs/by-name/nl/nlohmann_json/package.nix
index b9bfd07ee3a4..2425a455862b 100644
--- a/pkgs/by-name/nl/nlohmann_json/package.nix
+++ b/pkgs/by-name/nl/nlohmann_json/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
+  testers,
 }:
 let
   testData = fetchFromGitHub {
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   postInstall = "rm -rf $out/lib64";
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   __structuredAttrs = true;
 
   meta = {
@@ -72,5 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ miniharinn ];
+    pkgConfigModules = [ "nlohmann_json" ];
   };
 })
