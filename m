From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katex: pin yarn-berry nodejs to 22 to dodge rollup 2.x require.extensions break
Date: Sat, 23 May 2026 04:57:20 +0000
Message-ID: <523240.patch.b71bb0420af4@nixpkgs.nixlore.dev>
In-Reply-To: <523240@nixpkgs.nixlore.dev>
References: <523240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523240/commits/b71bb0420af49b180b061daed103738a9b974e57
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/katex/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/katex/package.nix b/pkgs/by-name/ka/katex/package.nix
index 154eb8b0bdce..9b2f5216190e 100644
--- a/pkgs/by-name/ka/katex/package.nix
+++ b/pkgs/by-name/ka/katex/package.nix
@@ -2,12 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  yarn-berry,
+  yarn-berry_4,
   nodejs,
+  nodejs_22,
   makeBinaryWrapper,
   nix-update-script,
 }:
 
+let
+  # rollup 2.x breaks on nodejs 24.15+ require.extensions regression. https://github.com/nodejs/node/issues/62786
+  yarn-berry = yarn-berry_4.override { nodejs = nodejs_22; };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "katex";
   version = "0.16.28";
@@ -33,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     yarn-berry.yarnBerryConfigHook
     yarn-berry
-    nodejs
+    nodejs_22
     makeBinaryWrapper
   ];
 
