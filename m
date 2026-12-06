From: "Charlotte Van Petegem" <charlotte@vanpetegem.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] udp2raw: 20230206.0 -> 20261129.0
Date: Sun, 06 Dec 2026 01:24:29 +0000
Message-ID: <598159.patch.ca71ca2dc516@nixpkgs.nixlore.dev>
In-Reply-To: <598159@nixpkgs.nixlore.dev>
References: <598159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598159/commits/ca71ca2dc5165b6dc47530684cd64cc232dbaaec
X-GitHub-Login: VlaDexa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wangyu-/udp2raw/releases/tag/20261129.0

(cherry picked from commit 4adfe6c164f77e1507f50f56077da0e8420210f4)
---
 pkgs/by-name/ud/udp2raw/package.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ud/udp2raw/package.nix b/pkgs/by-name/ud/udp2raw/package.nix
index cce599b761a3..4fe2b9248b0f 100644
--- a/pkgs/by-name/ud/udp2raw/package.nix
+++ b/pkgs/by-name/ud/udp2raw/package.nix
@@ -2,21 +2,19 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  gnumake,
   makeWrapper,
   iptables,
-  glibc,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "udp2raw";
-  version = "20230206.0";
+  version = "20261129.0";
 
   src = fetchFromGitHub {
     owner = "wangyu-";
     repo = "udp2raw";
     rev = finalAttrs.version;
-    hash = "sha256-mchSaqw6sOJ7+dydCM8juP7QMOVUrPL4MFA79Rvyjdo=";
+    hash = "sha256-VscSXKD5vLl43LCfef77jHlyv9FZEo9KeiTVGhboSVg=";
   };
 
   nativeBuildInputs = [
@@ -40,17 +38,13 @@ stdenv.mkDerivation (finalAttrs: {
     "cc_local=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}c++"
   ];
 
-  makeTarget = "all";
-
   installPhase = ''
     runHook preInstall
+
     install -Dm755 udp2raw "$out/bin/udp2raw"
-    runHook postInstall
-  '';
+    wrapProgram "$out/bin/udp2raw" --prefix PATH : "${lib.makeBinPath [ iptables ]}"
 
-  postInstall = ''
-    wrapProgram "$out/bin/udp2raw" \
-      --prefix PATH : "${lib.makeBinPath [ iptables ]}"
+    runHook postInstall
   '';
 
   meta = {
