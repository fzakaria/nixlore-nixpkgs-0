From: "KangaZero" <samuelyongw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dnsperf: 2.14.0 -> 2.16.0
Date: Tue, 01 Sep 2026 07:32:08 +0000
Message-ID: <558706.patch.1ea6522f68f9@nixpkgs.nixlore.dev>
In-Reply-To: <558706@nixpkgs.nixlore.dev>
References: <558706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558706/commits/1ea6522f68f9014c1bfd26a4aa1f61382fe58d40
X-GitHub-Login: KangaZero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream moved to Codeberg, so using `fetchFromCodeberg` now
Added `strictDeps`
---
 pkgs/by-name/dn/dnsperf/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/dn/dnsperf/package.nix b/pkgs/by-name/dn/dnsperf/package.nix
index fe4d507a800d..c629a0cdfab8 100644
--- a/pkgs/by-name/dn/dnsperf/package.nix
+++ b/pkgs/by-name/dn/dnsperf/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   autoreconfHook,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   fetchpatch,
   ldns,
   libck,
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "dnsperf";
-  version = "2.14.0";
+  version = "2.16.0";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "DNS-OARC";
     repo = "dnsperf";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-eDDVNFMjj+0wEBe1qO6r4Bai554Sp+EmP86reJ/VXGk=";
+    hash = "sha256-4DSIdEj7fqDLaT7ZrLg/bgK/QeCE4puMdWr18h9Tr0A=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ];
 
+  strictDeps = true;
+
   patches = lib.optionals stdenv.hostPlatform.isMusl [
     # dnsperf doesn't have support for musl (https://github.com/DNS-OARC/dnsperf/issues/265)
     # and strerror_r returns int on non-glibc: https://github.com/NixOS/nixpkgs/issues/370498
