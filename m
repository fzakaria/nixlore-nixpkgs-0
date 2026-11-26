From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] toml11: add cmakeConfigModules/hasCmakeConfigModules
Date: Thu, 26 Nov 2026 13:40:37 +0000
Message-ID: <593639.patch.d308501fcf1c@nixpkgs.nixlore.dev>
In-Reply-To: <593639@nixpkgs.nixlore.dev>
References: <593639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593639/commits/d308501fcf1c8b4cbb8dfca4780c3cc4f460a472
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/toml11/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/to/toml11/package.nix b/pkgs/by-name/to/toml11/package.nix
index 803a56b9f773..d4cc81b1704f 100644
--- a/pkgs/by-name/to/toml11/package.nix
+++ b/pkgs/by-name/to/toml11/package.nix
@@ -6,6 +6,7 @@
   doctest,
   fetchpatch,
   nlohmann_json,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,6 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = true;
 
+  passthru.tests.cmake-config = testers.hasCmakeConfigModules {
+    package = finalAttrs.finalPackage;
+  };
+
   meta = {
     changelog = "https://github.com/ToruNiina/toml11/blob/${finalAttrs.src.tag}/docs/content.en/docs/changelog/_index.md";
     homepage = "https://github.com/ToruNiina/toml11";
@@ -75,5 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.cobalt ];
     platforms = lib.platforms.unix ++ lib.platforms.windows;
+    cmakeConfigModules = [ "toml11" ];
   };
 })
