From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pigz: add some `nativeCheckInputs`
Date: Thu, 04 Jun 2026 20:17:36 +0000
Message-ID: <528109.patch.d4df27fea5b3@nixpkgs.nixlore.dev>
In-Reply-To: <528109@nixpkgs.nixlore.dev>
References: <528109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528109/commits/d4df27fea5b30b5d81a5d51b3bc835b6422cd1c1
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it uses `which compress` in its tests
---
 pkgs/by-name/pi/pigz/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
index 22b9e31c049d..e81f417312ee 100644
--- a/pkgs/by-name/pi/pigz/package.nix
+++ b/pkgs/by-name/pi/pigz/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchFromGitHub,
   zlib,
+  ncompress,
+  which,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -33,6 +35,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   doCheck = stdenv.hostPlatform.isLinux;
   checkTarget = "tests";
+  nativeCheckInputs = [
+    which
+    ncompress
+  ];
+
   installPhase = ''
     runHook preInstall
 
