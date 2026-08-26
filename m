From: "Edoardo Signorini" <mail@edoars.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sage: fix tests with gfan 0.8beta
Date: Wed, 26 Aug 2026 09:29:12 +0000
Message-ID: <556685.patch.d4e8fcc63058@nixpkgs.nixlore.dev>
In-Reply-To: <556685@nixpkgs.nixlore.dev>
References: <556685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556685/commits/d4e8fcc63058392d38d2c047241a6b8b97ad4844
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sage/sage-src.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sa/sage/sage-src.nix b/pkgs/by-name/sa/sage/sage-src.nix
index 5707ccfb275f..a5d68c8e7974 100644
--- a/pkgs/by-name/sa/sage/sage-src.nix
+++ b/pkgs/by-name/sa/sage/sage-src.nix
@@ -160,6 +160,13 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-EMn/fr5WlRQtFj5GHo02kczasmKaiqFfRSVZo2uvOPI=";
     })
 
+    # https://github.com/sagemath/sage/pull/42480, landed in 10.10.beta5
+    (fetchpatch2 {
+      name = "gfan-0_8-doctest-order.patch";
+      url = "https://github.com/sagemath/sage/commit/7ee0e41ce28f2c52b2ecb1041032e605af4ce0cc.patch?full_index=1";
+      hash = "sha256-msXUEbeO2rbP5m+EV8WmX6i8oQIfRLWEDGbIdz//lek=";
+    })
+
     # work around https://github.com/ipython/ipython/issues/15207, which
     # will likely be properly fixed in IPython 9.16.
     ./patches/ipython-9_15-workaround.patch
