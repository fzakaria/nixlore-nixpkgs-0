From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspcud: fix build with cmake4
Date: Sun, 12 Oct 2025 21:56:05 +0000
Message-ID: <451476.patch.60aa42accf2d@nixpkgs.nixlore.dev>
In-Reply-To: <451476@nixpkgs.nixlore.dev>
References: <451476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451476/commits/60aa42accf2dd7a7195b7f64127033ec9cbfcf94
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/aspcud/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/as/aspcud/package.nix b/pkgs/by-name/as/aspcud/package.nix
index 4c72083c2c76..85219aa1b1be 100644
--- a/pkgs/by-name/as/aspcud/package.nix
+++ b/pkgs/by-name/as/aspcud/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   boost,
   catch2,
   cmake,
@@ -20,6 +21,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-PdRfpmH7zF5dn+feoijtzdSUjaYhjHwyAUfuYoWCL9E=";
   };
 
+  patches = [
+    # Bump minimal version of cmake to 3.10
+    (fetchpatch {
+      url = "https://github.com/potassco/aspcud/commit/d88c1aad6f9c1c0081aa1a0eea94ecc7d4ebf855.patch?full_index=1";
+      hash = "sha256-JDNpXLb3ow4JnsZrQ8HqGrRpf/6H/ozJca52pIRVo2w=";
+      excludes = [ "cmake/FindRE2C.cmake" ];
+    })
+  ];
+
   postPatch = ''
     cp ${catch2}/include/catch2/catch.hpp libcudf/tests/catch.hpp
   '';
