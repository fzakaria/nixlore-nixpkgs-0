From: "Sander" <hey@sandydoo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: use finalAttrs.src in passthru.doc
Date: Tue, 17 Mar 2026 14:44:05 +0000
Message-ID: <500741.patch.7dad78180d4b@nixpkgs.nixlore.dev>
In-Reply-To: <500741@nixpkgs.nixlore.dev>
References: <500741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500741/commits/7dad78180d4b38c2743fc58e30a603589888fede
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use finalAttrs.src so the doc derivation always follows the overridden source.
---
 pkgs/development/interpreters/python/cpython/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index e674de90810f..ea245419214f 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -819,7 +819,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = passthru // {
     doc = stdenv.mkDerivation {
-      inherit src;
+      inherit (finalAttrs) src;
       name = "python${pythonVersion}-${version}-doc";
 
       dontConfigure = true;
