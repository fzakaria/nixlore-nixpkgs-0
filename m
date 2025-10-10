From: "kilianar" <mail@kilianar.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muparserx: fix build against CMake >= 4.0
Date: Fri, 10 Oct 2025 21:39:26 +0000
Message-ID: <450807.patch.fe3f300887c2@nixpkgs.nixlore.dev>
In-Reply-To: <450807@nixpkgs.nixlore.dev>
References: <450807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450807/commits/fe3f300887c27abf24d28764a2f9ce0438b8d56c
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muparserx/package.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/by-name/mu/muparserx/package.nix b/pkgs/by-name/mu/muparserx/package.nix
index d30fac0d67f6..e1a3fda9d1f4 100644
--- a/pkgs/by-name/mu/muparserx/package.nix
+++ b/pkgs/by-name/mu/muparserx/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,6 +19,22 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  patches = [
+    # must be applied in order
+
+    # cmake min required 2.8.12 -> 3.3
+    (fetchpatch {
+      url = "https://github.com/beltoforion/muparserx/commit/d671af0882d4ba09a4bba810877b796f1877d41e.patch?full_index=1";
+      hash = "sha256-4pJrPTMVpTLZWu+PpTtgmtzryObw6vY/kjgsrPDqljw=";
+    })
+
+    # cmake min required 3.3 -> 3.17
+    (fetchpatch {
+      url = "https://github.com/beltoforion/muparserx/commit/c605872591d542e1630e3fcc4b292d8a0702acd2.patch?full_index=1";
+      hash = "sha256-CZPh/+vBhuUXGGEE1fPQiaojpInWhGmFk1HG9pGuAPw=";
+    })
+  ];
+
   doCheck = true;
   checkPhase = ''
     echo "***Muparserx self-test***"
