From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xterm: switch to `finalAttrs`
Date: Tue, 28 Oct 2025 19:22:12 +0000
Message-ID: <456542.patch.56536d53813c@nixpkgs.nixlore.dev>
In-Reply-To: <456542@nixpkgs.nixlore.dev>
References: <456542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456542/commits/56536d53813cc3d8ccb6a761f9b11805cbf9c6e4
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xterm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 6469a9415881..5a3d3992588a 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -22,14 +22,14 @@
   enableDecLocator ? true,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xterm";
   version = "406";
 
   src = fetchurl {
     urls = [
-      "https://invisible-island.net/archives/xterm/${pname}-${version}.tgz"
-      "https://invisible-mirror.net/archives/xterm/${pname}-${version}.tgz"
+      "https://invisible-island.net/archives/xterm/${finalAttrs.pname}-${finalAttrs.version}.tgz"
+      "https://invisible-mirror.net/archives/xterm/${finalAttrs.pname}-${finalAttrs.version}.tgz"
     ];
     hash = "sha256-Bm6y1mQwiX/h2t0nFVTM2uM9d8USEmp1j8TeN7EUh5k=";
   };
@@ -125,4 +125,4 @@ stdenv.mkDerivation rec {
     changelog = "https://invisible-island.net/xterm/xterm.log.html";
     mainProgram = "xterm";
   };
-}
+})
