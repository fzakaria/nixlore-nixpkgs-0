From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hw-probe: migrate to finalAttrs; enable strictDeps and __structuredAttrs
Date: Wed, 01 Jul 2026 17:41:50 +0000
Message-ID: <537512.patch.4cb7fd0a0ef0@nixpkgs.nixlore.dev>
In-Reply-To: <537512@nixpkgs.nixlore.dev>
References: <537512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537512/commits/4cb7fd0a0ef08d43086e8deea08943d16bc166dd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hw-probe/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/hw/hw-probe/package.nix b/pkgs/by-name/hw/hw-probe/package.nix
index a3ab3d20fc02..d9521ba04fde 100644
--- a/pkgs/by-name/hw/hw-probe/package.nix
+++ b/pkgs/by-name/hw/hw-probe/package.nix
@@ -52,17 +52,20 @@
   # , pnputils # pnputils (lspnp) isn't currently in nixpkgs and appears to be poorly maintained
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hw-probe";
   version = "1.6.6";
 
   src = fetchFromGitHub {
     owner = "linuxhw";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-8dLfk2k7xG2CXMHfMPrpgq43j3ttj5a0bgNPEahl2rQ=";
+    repo = "hw-probe";
+    rev = finalAttrs.version;
+    hash = "sha256-8dLfk2k7xG2CXMHfMPrpgq43j3ttj5a0bgNPEahl2rQ=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   makeFlags = [ "prefix=$(out)" ];
 
   nativeBuildInputs = [ makeWrapper ];
@@ -152,4 +155,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ rehno-lindeque ];
     mainProgram = "hw-probe";
   };
-}
+})
