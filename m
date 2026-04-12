From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] tectonic-unwrapped: share passthru.tests with wrapped tectonic
Date: Sun, 12 Apr 2026 09:03:26 +0000
Message-ID: <509216.patch.a3d70cceac71@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216/commits/a3d70cceac7181a6314b04a330448b2455652a3b
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tectonic-unwrapped/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/te/tectonic-unwrapped/package.nix b/pkgs/by-name/te/tectonic-unwrapped/package.nix
index 325744cdf537..649ded603f4d 100644
--- a/pkgs/by-name/te/tectonic-unwrapped/package.nix
+++ b/pkgs/by-name/te/tectonic-unwrapped/package.nix
@@ -21,6 +21,9 @@
   harfbuzzFull,
   openssl,
   icu,
+
+  # passthru.tests
+  tectonic,
 }:
 
 let
@@ -91,6 +94,10 @@ buildRustPackage (finalAttrs: {
 
   doCheck = true;
 
+  passthru = {
+    inherit (tectonic.passthru) tests;
+  };
+
   meta = {
     description = "Modernized, complete, self-contained TeX/LaTeX engine, powered by XeTeX and TeXLive";
     homepage = "https://tectonic-typesetting.github.io/";
