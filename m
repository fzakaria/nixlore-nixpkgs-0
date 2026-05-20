From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] casacore: fix build on darwin
Date: Wed, 20 May 2026 01:01:48 +0000
Message-ID: <522111.patch.ec39d13c2ba9@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111/commits/ec39d13c2ba9035c30f3b1d240e6ab293ee54295
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casacore/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ca/casacore/package.nix b/pkgs/by-name/ca/casacore/package.nix
index 5a026b41ba10..13323464fef4 100644
--- a/pkgs/by-name/ca/casacore/package.nix
+++ b/pkgs/by-name/ca/casacore/package.nix
@@ -101,6 +101,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "PORTABLE" true)
     (lib.cmakeBool "USE_PCH" false)
     (lib.cmakeBool "BUILD_FFTPACK_DEPRECATED" true) # Needed for casacpp
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Upstream probes this flag, but it fails on darwin, so pass it explicitly
+    (lib.cmakeFeature "CMAKE_Fortran_FLAGS" "-fallow-argument-mismatch")
   ];
 
   meta = {
