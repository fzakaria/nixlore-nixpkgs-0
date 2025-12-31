From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lean2: fix build with cmake4
Date: Wed, 31 Dec 2025 18:59:20 +0000
Message-ID: <475695.patch.6c492fdc28c8@nixpkgs.nixlore.dev>
In-Reply-To: <475695@nixpkgs.nixlore.dev>
References: <475695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475695/commits/6c492fdc28c8b0f6c182265c3489395405b2bcef
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean2/package.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/by-name/le/lean2/package.nix b/pkgs/by-name/le/lean2/package.nix
index bf5c2aec400b..cc1cab7aed9f 100644
--- a/pkgs/by-name/le/lean2/package.nix
+++ b/pkgs/by-name/le/lean2/package.nix
@@ -31,6 +31,20 @@ stdenv.mkDerivation {
       sha256 = "060mvqn9y8lsn4l20q9rhamkymzsgh0r1vzkjw78gnj8kjw67jl5";
     })
   ];
+
+  postPatch = ''
+    substituteInPlace src/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
+
+    # 'class lean::static_matrix<T, X>' has no member named 'get'
+    substituteInPlace src/util/lp/static_matrix.h \
+      --replace-fail "m_matrix.get(" "m_matrix.get_elem("
+
+    # 'const class lean::static_matrix<T, X>' has no member named 'get_value_of_column_cell'
+    substituteInPlace src/util/lp/static_matrix.cpp \
+     --replace-fail "A.get_value_of_column_cell(col)" "A[col]"
+  '';
+
   nativeBuildInputs = [
     cmake
     makeWrapper
