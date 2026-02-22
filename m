From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sc: 2024-08-15 -> 7.16_1.1.4
Date: Sun, 22 Feb 2026 03:12:43 +0000
Message-ID: <492925.patch.d12fc160312b@nixpkgs.nixlore.dev>
In-Reply-To: <492925@nixpkgs.nixlore.dev>
References: <492925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492925/commits/d12fc160312bb342a3da4efdbceaea7baf5fdfd1
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes the versioning scheme to match pkgs/README.md
Fixes #492855
---
 pkgs/by-name/sc/sc/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sc/sc/package.nix b/pkgs/by-name/sc/sc/package.nix
index e7b7b79075f8..8aa5483f4d77 100644
--- a/pkgs/by-name/sc/sc/package.nix
+++ b/pkgs/by-name/sc/sc/package.nix
@@ -5,15 +5,15 @@
   bison,
   lib,
 }:
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "sc";
-  version = "2024-08-15";
+  version = "7.16_1.1.4";
 
   src = fetchFromGitHub {
     repo = "sc";
     owner = "n-t-roff";
-    rev = "e029bc0fb5fa29da1fd23b04fa2a97039a96d2ba";
-    hash = "sha256-JQY+ixHL+TpP4YRpgB9GP4jO5+PBMS/v5Ad3Ux0+yuQ=";
+    tag = finalAttrs.version;
+    hash = "sha256-qC7UQQqprT0Td7TCCe7iB9qJIBp47GW3aBAon27Katg=";
   };
 
   buildInputs = [ ncurses ];
@@ -44,4 +44,4 @@ stdenv.mkDerivation {
     license = lib.licenses.unlicense;
     maintainers = [ lib.maintainers.claes ];
   };
-}
+})
