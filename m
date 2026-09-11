From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] rkflashtool: fix cross compilation
Date: Fri, 11 Sep 2026 18:46:34 +0000
Message-ID: <562365.patch.2a4b32a9a3f8@nixpkgs.nixlore.dev>
In-Reply-To: <562365@nixpkgs.nixlore.dev>
References: <562365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562365/commits/2a4b32a9a3f82bbe348624628bd72a9890c956cb
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes building with `pkgsCross`.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/rk/rkflashtool/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/rk/rkflashtool/package.nix b/pkgs/by-name/rk/rkflashtool/package.nix
index dabb652d8a9d..bf9be948e95d 100644
--- a/pkgs/by-name/rk/rkflashtool/package.nix
+++ b/pkgs/by-name/rk/rkflashtool/package.nix
@@ -15,9 +15,19 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-K8DsWAyqeQsK7mNDiKkRCkKbr0uT/yxPzj2atYP1Ezk=";
   };
 
+  postPatch = ''
+    # Fix cross compilation
+    substituteInPlace Makefile \
+      --replace-fail "pkg-config" "$PKG_CONFIG"
+  '';
+
   buildInputs = [ libusb1 ];
   nativeBuildInputs = [ pkg-config ];
 
+  makeFlags = [
+    "CROSSPREFIX=${stdenv.cc.targetPrefix}"
+  ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp rkunpack rkcrc rkflashtool rkparameters rkparametersblock rkunsign rkmisc $out/bin
