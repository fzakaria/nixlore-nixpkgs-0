From: "tphanir" <phanirajtelukunta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pbc: init at 1.0.0
Date: Mon, 01 Sep 2025 07:57:27 +0000
Message-ID: <439102.patch.87c2d6a4f689@nixpkgs.nixlore.dev>
In-Reply-To: <439102@nixpkgs.nixlore.dev>
References: <439102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439102/commits/87c2d6a4f68915480b2bf9ff5c7d776cc885ad26
X-GitHub-Login: tphanir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pbc/package.nix | 50 +++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/pb/pbc/package.nix

diff --git a/pkgs/by-name/pb/pbc/package.nix b/pkgs/by-name/pb/pbc/package.nix
new file mode 100644
index 000000000000..5486ce69ac63
--- /dev/null
+++ b/pkgs/by-name/pb/pbc/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gmp,
+  flex,
+  bison,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pbc";
+  version = "1.0.0";
+
+  src = fetchurl {
+    url = "https://crypto.stanford.edu/pbc/files/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-GCdaNnKDB3uv419EMgBJnjsZxKN1SVPaKhsvDWtZItw=";
+  };
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  buildInputs = [
+    gmp
+  ];
+  nativeBuildInputs = [
+    bison
+    flex
+  ];
+
+  strictDeps = true;
+
+  env = {
+    LEX = "flex";
+    LEXLIB = "-lfl";
+    ac_cv_lib_fl_yywrap = "yes";
+  };
+
+  meta = {
+    description = "Pairing-based cryptography library by Stanford";
+    homepage = "https://crypto.stanford.edu/pbc/";
+    license = with lib.licenses; [
+      lgpl3Only
+      asl20
+    ];
+    maintainers = with lib.maintainers; [ tphanir ];
+    platforms = lib.platforms.unix;
+  };
+})
