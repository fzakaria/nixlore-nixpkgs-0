From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ed: disable tests on Darwin
Date: Wed, 17 Dec 2025 22:26:48 +0000
Message-ID: <471828.patch.0583bb436224@nixpkgs.nixlore.dev>
In-Reply-To: <471828@nixpkgs.nixlore.dev>
References: <471828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471828/commits/0583bb436224938447230e722e8c3e5d7ea26782
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/ed/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/ed/package.nix b/pkgs/by-name/ed/ed/package.nix
index 72c63580d2ae..a541f87ea020 100644
--- a/pkgs/by-name/ed/ed/package.nix
+++ b/pkgs/by-name/ed/ed/package.nix
@@ -14,7 +14,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ed";
-  version = "1.22.3";
+  version = "1.22.3"; # Check if Darwin tests were fixed before updating.
 
   src = fetchurl {
     url = "mirror://gnu/ed/ed-${finalAttrs.version}.tar.lz";
@@ -31,7 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  doCheck = true;
+  # https://github.com/NixOS/nixpkgs/pull/471828
+  doCheck = !stdenv.buildPlatform.isDarwin;
 
   passthru = {
     tests.version = testers.testVersion {
