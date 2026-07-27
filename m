From: "Zirconium419122" <rasmus@liaskar.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fastchess: 1.8.0-alpha -> 1.8.2-alpha
Date: Mon, 27 Jul 2026 14:07:53 +0000
Message-ID: <546312.patch.d8b37156ad64@nixpkgs.nixlore.dev>
In-Reply-To: <546312@nixpkgs.nixlore.dev>
References: <546312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546312/commits/d8b37156ad6444822ed5b9122189948551f03516
X-GitHub-Login: Zirconium419122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fastchess/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fastchess/package.nix b/pkgs/by-name/fa/fastchess/package.nix
index cbd9621441ab..a0f2d552d4b2 100644
--- a/pkgs/by-name/fa/fastchess/package.nix
+++ b/pkgs/by-name/fa/fastchess/package.nix
@@ -8,19 +8,21 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fastchess";
-  version = "1.8.0-alpha";
+  version = "1.8.2-alpha";
 
   src = fetchFromGitHub {
     owner = "Disservin";
     repo = "fastchess";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FwBsFgFNPbIL1bzQU1Uxf6JAxWKJXaJx1iZV+1hchX0=";
+    hash = "sha256-jeD29xc7xcNapvHKWw4deTCxyCNdpcnBY4/BGe3S8Zw=";
   };
 
   nativeBuildInputs = [
     lowdown-unsandboxed
   ];
 
+  enableParallelBuilding = true;
+
   postPatch = ''
     substituteInPlace app/Makefile \
       --replace "-march=native" ""
