From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] transmission_4: Unvendor fast-float
Date: Sun, 02 Nov 2025 21:07:08 +0000
Message-ID: <457906.patch.96da21df3424@nixpkgs.nixlore.dev>
In-Reply-To: <457906@nixpkgs.nixlore.dev>
References: <457906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457906/commits/96da21df3424171df23bb644cc7f65c150444562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/p2p/transmission/4.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 95650f52160f..acf9ef6ef7bd 100644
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
