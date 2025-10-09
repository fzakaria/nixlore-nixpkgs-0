From: "Zain Kergaye" <zain4utah@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] br-laser: fix build with cmake 4
Date: Thu, 09 Oct 2025 20:05:19 +0000
Message-ID: <450422.patch.ae7fc6c591a9@nixpkgs.nixlore.dev>
In-Reply-To: <450422@nixpkgs.nixlore.dev>
References: <450422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450422/commits/ae7fc6c591a9cf12b7b33c01e240f1f6a4af3643
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brlaser/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/br/brlaser/package.nix b/pkgs/by-name/br/brlaser/package.nix
index 2cc36dd9d4ed..0a448375e94c 100644
--- a/pkgs/by-name/br/brlaser/package.nix
+++ b/pkgs/by-name/br/brlaser/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   zlib,
   cups,
@@ -18,6 +19,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-a+TjLmjqBz0b7v6kW1uxh4BGzrYOQ8aMdVo4orZeMT4=";
   };
 
+  patches = [
+    (fetchpatch {
+      url = "https://github.com/Owl-Maintain/brlaser/pull/43/commits/c50b645ca9dbd0fbb4dcbb914de0b7efb26c1c9b.patch";
+      hash = "sha256-1AAoaSGGeoXm5/8tW0j4z07G/K9iX1i4g22oTcBnmMI=";
+    })
+  ];
+
   nativeBuildInputs = [
     cmake
     cups
