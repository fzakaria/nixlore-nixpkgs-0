From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.requests-http-message-signatures: migrate to finalAttrs
Date: Sun, 26 Jul 2026 09:48:56 +0000
Message-ID: <545891.patch.eee954bc5de5@nixpkgs.nixlore.dev>
In-Reply-To: <545891@nixpkgs.nixlore.dev>
References: <545891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545891/commits/eee954bc5de511ae885ff940fe80d4fddcc01d5d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../requests-http-message-signatures/default.nix          | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/requests-http-message-signatures/default.nix b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
index b77c47c6339d..214a1d0a4f66 100644
--- a/pkgs/development/python-modules/requests-http-message-signatures/default.nix
+++ b/pkgs/development/python-modules/requests-http-message-signatures/default.nix
@@ -8,7 +8,7 @@
   requests,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "requests-http-message-signatures";
   version = "0.3.0";
   pyproject = true;
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     domain = "dev.funkwhale.audio";
     owner = "funkwhale";
     repo = "requests-http-message-signatures";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-1GObY+bF5wwgjDORUlO61bmIadK+EpZtyYGMgS9Bqzg=";
   };
 
@@ -38,8 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Request authentication plugin implementing IETF HTTP Message Signatures";
     homepage = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures";
-    changelog = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures/-/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://dev.funkwhale.audio/funkwhale/requests-http-message-signatures/-/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     teams = [ lib.teams.ngi ];
   };
-}
+})
