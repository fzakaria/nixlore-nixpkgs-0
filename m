From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cp437: fix build on darwin, modernize
Date: Wed, 16 Sep 2026 11:16:05 +0000
Message-ID: <563851.patch.597b417dfc05@nixpkgs.nixlore.dev>
In-Reply-To: <563851@nixpkgs.nixlore.dev>
References: <563851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563851/commits/597b417dfc0560dfa0f54a6457ad990a8bc66762
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cp437/package.nix | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cp/cp437/package.nix b/pkgs/by-name/cp/cp437/package.nix
index 1f45365ca434..bb50be457a84 100644
--- a/pkgs/by-name/cp/cp437/package.nix
+++ b/pkgs/by-name/cp/cp437/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  libiconv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -11,10 +12,19 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "keaston";
     repo = "cp437";
-    rev = "v${finalAttrs.version}";
-    sha256 = "18f4mnfnyviqclbhmbhix80k823481ypkwbp26qfvhnxdgzbggcc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jL23/mvdwu2wEXfxeX1AZAg0AeoRrgoXZThub52txKE=";
   };
 
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    libiconv
+  ];
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "SYSTEM=${stdenv.hostPlatform.uname.system}"
+  ];
+
   installPhase = ''
     install -Dm755 cp437 -t $out/bin
   '';
@@ -28,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ jb55 ];
     mainProgram = "cp437";
+    platforms = lib.platforms.unix;
   };
 })
