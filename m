From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cflow: 1.7 -> 1.8
Date: Thu, 31 Jul 2025 01:07:00 +0000
Message-ID: <429722.patch.35bf41ffdd22@nixpkgs.nixlore.dev>
In-Reply-To: <429722@nixpkgs.nixlore.dev>
References: <429722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429722/commits/35bf41ffdd2213a75cdc36d2a16aab4aff73a708
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cflow/package.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cf/cflow/package.nix b/pkgs/by-name/cf/cflow/package.nix
index e6685a63ab7d..06e0c6af6ca5 100644
--- a/pkgs/by-name/cf/cflow/package.nix
+++ b/pkgs/by-name/cf/cflow/package.nix
@@ -8,17 +8,18 @@
 
 stdenv.mkDerivation rec {
   pname = "cflow";
-  version = "1.7";
+  version = "1.8";
 
   src = fetchurl {
-    url = "mirror://gnu/${pname}/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-0BFGyvkAHiZhM0F8KoJYpktfwW/LCCoU9lKCBNDJcIY=";
+    url = "mirror://gnu/cflow/cflow-${version}.tar.bz2";
+    hash = "sha256-gyFie1W2x4d/akP8xvn4RqlLFHaggaA1Rl96eNNJmrg=";
   };
 
-  patchPhase = ''
-    substituteInPlace "src/cflow.h"					\
-      --replace "/usr/bin/cpp"						\
-                "$(cat ${stdenv.cc}/nix-support/orig-cc)/bin/cpp"
+  postPatch = ''
+    substituteInPlace "config.h.in" \
+      --replace-fail "[[__maybe_unused__]]" "__attribute__((__unused__))"
+    substituteInPlace "src/cflow.h" \
+      --replace-fail "/usr/bin/cpp" "${stdenv.cc.cc}/bin/cpp"
   '';
 
   buildInputs = [
