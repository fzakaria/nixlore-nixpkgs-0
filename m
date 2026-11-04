From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] qq: preserve upstream code signatures on Darwin
Date: Wed, 04 Nov 2026 17:02:11 +0000
Message-ID: <583236.patch.2a3fd834ad2e@nixpkgs.nixlore.dev>
In-Reply-To: <583236@nixpkgs.nixlore.dev>
References: <583236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583236/commits/2a3fd834ad2e33b6047b75a90f9397c85e44ef77
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qq/qq/darwin.nix  | 8 +++++---
 pkgs/by-name/qq/qq/package.nix | 2 +-
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qq/qq/darwin.nix b/pkgs/by-name/qq/qq/darwin.nix
index 8a6b1b20c192..c418b995a365 100644
--- a/pkgs/by-name/qq/qq/darwin.nix
+++ b/pkgs/by-name/qq/qq/darwin.nix
@@ -1,6 +1,6 @@
 {
   stdenv,
-  undmg,
+  _7zz,
 
   pname,
   passthru,
@@ -13,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   inherit (finalAttrs.passthru.source) version;
   inherit (finalAttrs.passthru) src;
 
-  nativeBuildInputs = [ undmg ];
-  sourceRoot = ".";
+  # _7zz uses "-sns-" to avoid invalidating the code signature.
+  nativeBuildInputs = [ _7zz ];
 
   installPhase = ''
     runHook preInstall
@@ -25,6 +25,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  dontStrip = true;
+
   passthru = passthru finalAttrs;
   meta = meta finalAttrs;
 })
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index c5cc4d4c0303..014b5c33b299 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   jq,
 
-  undmg,
+  _7zz,
   autoPatchelfHook,
   dpkg,
   makeShellWrapper,
