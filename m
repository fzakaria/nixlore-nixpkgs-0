From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libyuv: enable structuredAttrs, use --replace-fail
Date: Fri, 06 Nov 2026 17:01:47 +0000
Message-ID: <584088.patch.48e81270a04a@nixpkgs.nixlore.dev>
In-Reply-To: <584088@nixpkgs.nixlore.dev>
References: <584088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584088/commits/48e81270a04a0abe1a01d8b64e6d7df435672c4c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libyuv/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libyuv/package.nix b/pkgs/by-name/li/libyuv/package.nix
index f6336c7eec94..e71727d7d63b 100644
--- a/pkgs/by-name/li/libyuv/package.nix
+++ b/pkgs/by-name/li/libyuv/package.nix
@@ -45,8 +45,8 @@ stdenv.mkDerivation (finalAttrs: {
     cp ${./yuv.pc} $out/lib/pkgconfig/libyuv.pc
 
     substituteInPlace $out/lib/pkgconfig/libyuv.pc \
-      --replace "@PREFIX@" "$out" \
-      --replace "@VERSION@" "$version"
+      --replace-fail "@PREFIX@" "$out" \
+      --replace-fail "@VERSION@" "$version"
   '';
 
   # [==========] 3454 tests from 8 test suites ran.
@@ -62,6 +62,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postCheck
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://chromium.googlesource.com/libyuv/libyuv";
     description = "Open source project that includes YUV scaling and conversion functionality";
