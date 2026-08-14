From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zenoh-cpp: fix CMake export + clean
Date: Fri, 14 Aug 2026 09:43:51 +0000
Message-ID: <552603.patch.61b68d4b3c2f@nixpkgs.nixlore.dev>
In-Reply-To: <552603@nixpkgs.nixlore.dev>
References: <552603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552603/commits/61b68d4b3c2f7e6d2f8057571634a6d38e909552
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-cpp/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-cpp/package.nix b/pkgs/by-name/ze/zenoh-cpp/package.nix
index 5dd17a57ae9a..39dc08446c29 100644
--- a/pkgs/by-name/ze/zenoh-cpp/package.nix
+++ b/pkgs/by-name/ze/zenoh-cpp/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   cmake,
   zenoh-c,
 }:
@@ -17,9 +18,18 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-MwQKTxrQqfoASCRk+vBeS9EHvmh6sqrpqygQVrdGkWw=";
   };
 
+  patches = [
+    # ref. https://github.com/eclipse-zenoh/zenoh-cpp/pull/790 merged upstream
+    (fetchpatch2 {
+      name = "fix-cmake-exports-and-pc.patch";
+      url = "https://github.com/eclipse-zenoh/zenoh-cpp/commit/a55543277ce93fa3d0871b5b30fb18c04a283db2.patch?full_index=true";
+      hash = "sha256-oaCeLTrQ7veWzpTEKGo4pDmNLKmnBIjBkuX71vRtjoo=";
+    })
+  ];
+
   cmakeFlags = [
-    "-DZENOHCXX_ZENOHC=ON"
-    "-DZENOHCXX_ZENOHPICO=OFF"
+    (lib.cmakeBool "ZENOHCXX_ZENOHC" true)
+    (lib.cmakeBool "ZENOHCXX_ZENOHPICO" false)
   ];
 
   nativeBuildInputs = [
@@ -30,10 +40,8 @@ stdenv.mkDerivation (finalAttrs: {
     zenoh-c
   ];
 
-  postInstall = ''
-    substituteInPlace $out/lib/pkgconfig/zenohcxx.pc \
-      --replace-fail "\''${prefix}/" ""
-  '';
+  strictDeps = true;
+  __structuredAttrs = true;
 
   meta = {
     description = "C++ API for zenoh";
