From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wide-integer: init at 1.01
Date: Fri, 30 Jan 2026 13:10:26 +0000
Message-ID: <485318.patch.7a9c1d3d5815@nixpkgs.nixlore.dev>
In-Reply-To: <485318@nixpkgs.nixlore.dev>
References: <485318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485318/commits/7a9c1d3d5815e2b4740cd903426a5c40fccf613b
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wide-integer/package.nix | 27 ++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/wi/wide-integer/package.nix

diff --git a/pkgs/by-name/wi/wide-integer/package.nix b/pkgs/by-name/wi/wide-integer/package.nix
new file mode 100644
index 000000000000..0e5f8c2a0b75
--- /dev/null
+++ b/pkgs/by-name/wi/wide-integer/package.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wide-integer";
+  version = "1.01";
+
+  src = fetchFromGitHub {
+    owner = "ckormanyos";
+    repo = "wide-integer";
+    tag = "v${version}";
+    hash = "sha256-F1/bm8i5VUlKlQkYIXOmy4eUl/JcSLQ2FtdpiKxZHDw=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = {
+    homepage = "https://github.com/ckormanyos/wide-integer";
+    description = "implements a generic C++ template for uint128_t, uint256_t, uint512_t, uint1024_t, etc.";
+    license = with lib.licenses; [ boost ];
+    maintainers = with lib.maintainers; [ nyanloutre ];
+  };
+}
