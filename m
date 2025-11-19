From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actual-server: avoid aliased usage of cctools
Date: Wed, 19 Nov 2025 17:04:36 +0000
Message-ID: <463241.patch.cda429631665@nixpkgs.nixlore.dev>
In-Reply-To: <463241@nixpkgs.nixlore.dev>
References: <463241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463241/commits/cda42963166523c87c006988e6f01eea34a2a293
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actual-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ac/actual-server/package.nix b/pkgs/by-name/ac/actual-server/package.nix
index 01e3b187e504..7b2724ee50f3 100644
--- a/pkgs/by-name/ac/actual-server/package.nix
+++ b/pkgs/by-name/ac/actual-server/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  darwin,
+  cctools,
   fetchFromGitHub,
   jq,
   makeWrapper,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    darwin.cctools
+    cctools
   ];
 
   env = {
