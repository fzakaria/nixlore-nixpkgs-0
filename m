From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] diamond: add sqlite to build inputs
Date: Wed, 26 Aug 2026 19:13:18 +0000
Message-ID: <556811.patch.3a162fce1a7d@nixpkgs.nixlore.dev>
In-Reply-To: <556811@nixpkgs.nixlore.dev>
References: <556811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556811/commits/3a162fce1a7d51719b9cc8a085d82f252fe94fec
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* since at least `v2.1.11`, upstream requires sqlite headers

Resolves: #556800
---
 pkgs/by-name/di/diamond/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diamond/package.nix b/pkgs/by-name/di/diamond/package.nix
index 5d08fc9d5c37..73ed5c947416 100644
--- a/pkgs/by-name/di/diamond/package.nix
+++ b/pkgs/by-name/di/diamond/package.nix
@@ -3,7 +3,8 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  zlib
+  sqlite,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -13,12 +14,15 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "bbuchfink";
     repo = "diamond";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qt9oNHru1qBwrcncqvQzjinWGfFW0jexOqHWCWHiWX0=";
   };
 
   nativeBuildInputs = [ cmake ];
-  buildInputs = [ zlib ];
+  buildInputs = [
+    sqlite
+    zlib
+  ];
 
   meta = {
     description = "Accelerated BLAST compatible local sequence aligner";
@@ -34,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       - Buchfink B, Reuter K, Drost HG, "Sensitive protein alignments at tree-of-life scale using DIAMOND", Nature Methods 18, 366–368 (2021). doi:10.1038/s41592-021-01101-x
     '';
     homepage = "https://github.com/bbuchfink/diamond";
+    changelog = "https://github.com/bbuchfink/diamond/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
