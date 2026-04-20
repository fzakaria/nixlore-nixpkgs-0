From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trace-cmd: modernize derivation
Date: Mon, 20 Apr 2026 19:36:23 +0000
Message-ID: <511847.patch.cdc37f7205cc@nixpkgs.nixlore.dev>
In-Reply-To: <511847@nixpkgs.nixlore.dev>
References: <511847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511847/commits/cdc37f7205ccacb2002877b2b36db5dd4ebe8506
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trace-cmd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trace-cmd/package.nix b/pkgs/by-name/tr/trace-cmd/package.nix
index b197b90e5aa4..feef55ea236a 100644
--- a/pkgs/by-name/tr/trace-cmd/package.nix
+++ b/pkgs/by-name/tr/trace-cmd/package.nix
@@ -14,12 +14,12 @@
   sourceHighlight,
   gitUpdater,
 }:
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "trace-cmd";
   version = "3.4";
 
   src = fetchzip {
-    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git/snapshot/trace-cmd-v${version}.tar.gz";
+    url = "https://git.kernel.org/pub/scm/utils/trace-cmd/trace-cmd.git/snapshot/trace-cmd-v${finalAttrs.version}.tar.gz";
     hash = "sha256-7IMInvVLIjGcHZvnSzhcne+4ieFa85ep7KMn2Oy9pF8=";
   };
 
@@ -107,4 +107,4 @@ stdenv.mkDerivation rec {
       wentasah
     ];
   };
-}
+})
