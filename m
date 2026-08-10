From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/36] tcl2048: use finalAttrs
Date: Mon, 10 Aug 2026 13:22:20 +0000
Message-ID: <551143.patch.fb32251de44e@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/fb32251de44e5da14fc69ed05bd40988b6a19020
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tc/tcl2048/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tc/tcl2048/package.nix b/pkgs/by-name/tc/tcl2048/package.nix
index 523a04c612ef..feee27c52896 100644
--- a/pkgs/by-name/tc/tcl2048/package.nix
+++ b/pkgs/by-name/tc/tcl2048/package.nix
@@ -6,12 +6,12 @@
   runtimeShell,
 }:
 
-tcl.mkTclDerivation rec {
+tcl.mkTclDerivation (finalAttrs: {
   pname = "tcl2048";
   version = "0.4.0";
 
   src = fetchurl {
-    url = "https://raw.githubusercontent.com/dbohdan/2048.tcl/v${version}/2048.tcl";
+    url = "https://raw.githubusercontent.com/dbohdan/2048.tcl/v${finalAttrs.version}/2048.tcl";
     sha256 = "53f5503efd7f029b2614b0f9b1e3aac6c0342735a3c9b811d74a5135fee3e89e";
   };
 
@@ -31,4 +31,4 @@ tcl.mkTclDerivation rec {
     mainProgram = "2048";
     platforms = lib.platforms.all;
   };
-}
+})
