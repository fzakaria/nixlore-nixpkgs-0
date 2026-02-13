From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] transmission_4: Unvendor fast-float
Date: Fri, 13 Feb 2026 14:57:14 +0000
Message-ID: <490130.patch.a3d5c390fff4@nixpkgs.nixlore.dev>
In-Reply-To: <490130@nixpkgs.nixlore.dev>
References: <490130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490130/commits/a3d5c390fff47acf3f458903c2652f720a8e4316
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 96da21df3424171df23bb644cc7f65c150444562)
---
 pkgs/applications/networking/p2p/transmission/4.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 2774a4903eae..74bd7e142267 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -17,6 +17,7 @@
   libutp,
   libdeflate,
   utf8cpp,
+  fast-float,
   fmt,
   libpsl,
   miniupnpc,
@@ -109,12 +110,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Excluding gtest since it is hardcoded to vendored version. The rest of the listed libraries are not packaged.
     pushd third-party
     for f in *; do
-        if [[ ! $f =~ googletest|wildmat|fast_float|wide-integer|jsonsl ]]; then
+        if [[ ! $f =~ googletest|wildmat|wide-integer|jsonsl ]]; then
             rm -r "$f"
         fi
     done
     popd
     rm \
+      cmake/FindFastFloat.cmake \
       cmake/FindFmt.cmake \
       cmake/FindUtfCpp.cmake
     # Upstream uses different config file name.
@@ -137,6 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     dht
+    fast-float
     fmt
     libb64
     libdeflate
