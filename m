From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unimap: 0.7.0 -> 0.8.0
Date: Wed, 25 Nov 2026 18:17:10 +0000
Message-ID: <593207.patch.6b85a36aa7a6@nixpkgs.nixlore.dev>
In-Reply-To: <593207@nixpkgs.nixlore.dev>
References: <593207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593207/commits/6b85a36aa7a699ea8aeef2a50d1dc67274bcd1ce
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add nmap to nativeCheckInputs, because the new CLI tests run nmap.

Diff: https://github.com/Edu4rdSHL/unimap/compare/0.7.0...0.8.0

Changelog: https://github.com/Edu4rdSHL/unimap/releases/tag/0.8.0
---
 pkgs/by-name/un/unimap/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/un/unimap/package.nix b/pkgs/by-name/un/unimap/package.nix
index d02ed9f5f80f..b39184045879 100644
--- a/pkgs/by-name/un/unimap/package.nix
+++ b/pkgs/by-name/un/unimap/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "unimap";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "Edu4rdSHL";
     repo = "unimap";
     rev = finalAttrs.version;
-    hash = "sha256-QQZNeZUB6aHnYz7B7uqL8I9gkk4JvQJ4TD9NxECd6JA=";
+    hash = "sha256-bRPOxK4wU8giK+fF7cFWEoWl2z7le5nOm4H6XvSYANA=";
   };
 
-  cargoHash = "sha256-1haSdmhK14XvKunSbj9jPTuHJK5tWdzdFAqxhg2TI0s=";
+  cargoHash = "sha256-CFyFjASiuCPwWlv3fC0P9P5yIsb2tQt7hKbBYKyDOnQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -36,6 +36,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
 
+  nativeCheckInputs = [ nmap ];
+
   env = lib.optionalAttrs (stdenv.hostPlatform.isAarch && stdenv.hostPlatform.isLinux) {
     OPENSSL_NO_VENDOR = true;
   };
