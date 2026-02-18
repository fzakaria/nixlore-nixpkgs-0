From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monoDLLFixer: set pname and version
Date: Wed, 18 Feb 2026 09:21:22 +0000
Message-ID: <491691.patch.0c4a1c9f538f@nixpkgs.nixlore.dev>
In-Reply-To: <491691@nixpkgs.nixlore.dev>
References: <491691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491691/commits/0c4a1c9f538f51e1b72a12dc8039568a33d30c72
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monoDLLFixer/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/monoDLLFixer/package.nix b/pkgs/by-name/mo/monoDLLFixer/package.nix
index 61df37e1fda8..d3bcc56484c0 100644
--- a/pkgs/by-name/mo/monoDLLFixer/package.nix
+++ b/pkgs/by-name/mo/monoDLLFixer/package.nix
@@ -1,6 +1,11 @@
-{ stdenv, perl }:
+{
+  lib,
+  stdenv,
+  perl,
+}:
 stdenv.mkDerivation {
-  name = "mono-dll-fixer";
+  pname = "mono-dll-fixer";
+  version = lib.trivial.release;
   dllFixer = ./dll-fixer.pl;
   dontUnpack = true;
   installPhase = ''
