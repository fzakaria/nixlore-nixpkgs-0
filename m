From: "Quentin Frey" <51170829+Limosine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vnote: 3.20.1 -> 4.1.1
Date: Sun, 12 Jul 2026 15:03:03 +0000
Message-ID: <541070.patch.1a03eba4056a@nixpkgs.nixlore.dev>
In-Reply-To: <541070@nixpkgs.nixlore.dev>
References: <541070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541070/commits/1a03eba4056a5608a31ef5b38796447ca61edf95
X-GitHub-Login: Limosine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vn/vnote/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vn/vnote/package.nix b/pkgs/by-name/vn/vnote/package.nix
index 9813e92ec1ea..a6a94ca4ef3c 100644
--- a/pkgs/by-name/vn/vnote/package.nix
+++ b/pkgs/by-name/vn/vnote/package.nix
@@ -5,27 +5,21 @@
   fetchpatch,
   cmake,
   qt6,
+  qt6Packages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vnote";
-  version = "3.20.1";
+  version = "4.1.1";
 
   src = fetchFromGitHub {
     owner = "vnotex";
     repo = "vnote";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Ukik02qP7a86dgBTghD9wGKGpXkdGdxczg01APtcOAM=";
+    hash = "sha256-N7vH6nEA8RI/HyPslzBLEUzdh1WHPwZ7UxUtQ7O4mxU=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/vnotex/vnote/commit/7c59d0d061d30f8f1f57eab855b73d3b1f452df1.patch";
-      hash = "sha256-gt2JDO9kGR/bjTtqTaAdHDHm9UC3XMG6KgKeDdhhNNg=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     qt6.wrapQtAppsHook
@@ -38,6 +32,12 @@ stdenv.mkDerivation (finalAttrs: {
     qt6.qttools
     qt6.qt5compat
     qt6.qtwayland
+    qt6Packages.qtkeychain
+  ];
+
+  cmakeFlags = [
+    "-Dqtkeychain_SOURCE_DIR=${qt6Packages.qtkeychain}/include/qt6keychain"
+    "-Dqtkeychain_BINARY_DIR=${qt6Packages.qtkeychain}/lib"
   ];
 
   meta = {
