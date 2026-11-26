From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monocle: 1.6.1 -> 1.6.2
Date: Thu, 26 Nov 2026 09:20:38 +0000
Message-ID: <593511.patch.8106b45429a9@nixpkgs.nixlore.dev>
In-Reply-To: <593511@nixpkgs.nixlore.dev>
References: <593511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593511/commits/8106b45429a98fdd8c9b3e33430a6945fc67d042
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bgpkit/monocle/compare/v1.6.1...v1.6.2

Changelog: https://github.com/bgpkit/monocle/releases/tag/v1.6.2
---
 pkgs/by-name/mo/monocle/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/monocle/package.nix b/pkgs/by-name/mo/monocle/package.nix
index 17f424876bb0..27bbd077d269 100644
--- a/pkgs/by-name/mo/monocle/package.nix
+++ b/pkgs/by-name/mo/monocle/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  cacert,
   pkg-config,
   aws-lc,
   sqlite,
@@ -13,16 +14,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "monocle";
-  version = "1.6.1";
+  version = "1.6.2";
 
   src = fetchFromGitHub {
     owner = "bgpkit";
     repo = "monocle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HJb6Lae42XOMm6AEZrDRB7JT3Qr0128MibBfMpUEiAc=";
+    hash = "sha256-rib6T4zonSwzOaDfSP6TQaSOmkr2Tr2HzB5ystf2D8E=";
   };
 
-  cargoHash = "sha256-ph4z6XLFp8cO8FANFeDmoqaPfPQr5N4g3/Lwr3UrWL4=";
+  cargoHash = "sha256-LWVFzIx28kE805DOU8U8qrGJsqN40PUfRqm6umR9Wbs=";
 
   env = {
     AWS_LC_SYS_USE_SYSTEM = true;
@@ -40,7 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+  nativeCheckInputs = [
+    cacert
+    writableTmpDirAsHomeHook
+  ];
 
   # require internet access
   checkFlags = map (t: "--skip=${t}") [
