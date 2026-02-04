From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] magma: fix cuda 13 compatibility
Date: Wed, 04 Feb 2026 22:36:11 +0000
Message-ID: <487064.patch.81cb7e1d328d@nixpkgs.nixlore.dev>
In-Reply-To: <487064@nixpkgs.nixlore.dev>
References: <487064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487064/commits/81cb7e1d328d591a75d3207b2cc289a1c080788d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magma/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index 9aac8699c4c9..75b9b70e5f97 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -138,6 +138,16 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-Dfzq2gqoLSByCLWV5xvY/lXZeVa/yQ67lDSoIAa9jUU=";
     })
   ]
+  ++ lib.optionals cudaSupport [
+    # Fixes:
+    # error: 'struct cudaDeviceProp' has no member named 'clockRate'
+    # Context: https://github.com/icl-utk-edu/magma/issues/61
+    (fetchpatch {
+      name = "fix-cuda13-compat.patch";
+      url = "https://github.com/icl-utk-edu/magma/commit/235aefb7b064954fce09d035c69907ba8a87cbcd.patch";
+      hash = "sha256-i9InbxD5HtfonB/GyF9nQhFmok3jZ73RxGcIciGBGvU=";
+    })
+  ]
   ++ lib.optionals rocmSupport [
     # TODO: Drop both these patches on next magma release
     (fetchpatch {
