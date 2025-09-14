From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] mmtf-cpp: msgpack -> msgpack-cxx
Date: Sun, 14 Sep 2025 21:48:54 +0000
Message-ID: <443007.patch.94d22274c71c@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/94d22274c71c1226f5a2f4408b85aef863f7eb05
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmtf-cpp/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mm/mmtf-cpp/package.nix b/pkgs/by-name/mm/mmtf-cpp/package.nix
index 99f2287a20f2..80e30d7438a9 100644
--- a/pkgs/by-name/mm/mmtf-cpp/package.nix
+++ b/pkgs/by-name/mm/mmtf-cpp/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   cmake,
-  msgpack,
+  msgpack-cxx,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +19,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ msgpack ];
+  propagatedBuildInputs = [ msgpack-cxx ];
+
+  # Fix the build with msgpack-cxx ≥ 6.0.
+  #
+  # Upstream is unmaintained and does not plan to fix this; see
+  # <https://github.com/rcsb/mmtf-cpp/issues/44>.
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(msgpack)' 'find_package(msgpack-cxx)' \
+      --replace-fail msgpackc msgpack-cxx
+  '';
 
   meta = with lib; {
     description = "Library of exchange-correlation functionals with arbitrary-order derivatives";
