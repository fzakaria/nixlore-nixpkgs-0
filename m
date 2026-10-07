From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] optipng: Fix cross
Date: Wed, 07 Oct 2026 19:43:50 +0000
Message-ID: <571470.patch.1d4441de3710@nixpkgs.nixlore.dev>
In-Reply-To: <571470@nixpkgs.nixlore.dev>
References: <571470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571470/commits/1d4441de371043ef220adf57421dbf49cf334f83
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those Makefiles are pre-generated
---
 pkgs/by-name/op/optipng/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/op/optipng/package.nix b/pkgs/by-name/op/optipng/package.nix
index 37b4b0db54cd..ac180a25ed7f 100644
--- a/pkgs/by-name/op/optipng/package.nix
+++ b/pkgs/by-name/op/optipng/package.nix
@@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libpng ];
 
+  postPatch = ''
+    substituteInPlace ./third_party/gifread/Makefile ./third_party/minitiff/Makefile ./third_party/pnmio/Makefile \
+      --replace-fail "AR = ar" "AR = ${stdenv.cc.targetPrefix}ar" \
+      --replace-fail "RANLIB = ranlib" "RANLIB = ${stdenv.cc.targetPrefix}ranlib"
+  '';
+
   # Workaround for crash in cexcept.h. See
   # https://github.com/NixOS/nixpkgs/issues/28106
   preConfigure = ''
