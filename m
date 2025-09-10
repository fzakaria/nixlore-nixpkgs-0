From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] tarantool: 2.10.4 -> 3.5.0
Date: Wed, 10 Sep 2025 15:01:58 +0000
Message-ID: <441797.patch.5bf19e9c5e97@nixpkgs.nixlore.dev>
In-Reply-To: <441797@nixpkgs.nixlore.dev>
References: <441797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441797/commits/5bf19e9c5e97978c1c2ffe0572d875e9b5983181
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tarantool/tarantool/compare/2.10.4...3.5.0
---
 pkgs/by-name/ta/tarantool/package.nix | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tarantool/package.nix b/pkgs/by-name/ta/tarantool/package.nix
index f61eeae0247d..52dbb70b3387 100644
--- a/pkgs/by-name/ta/tarantool/package.nix
+++ b/pkgs/by-name/ta/tarantool/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  autoreconfHook,
   cmake,
   zlib,
   openssl,
@@ -15,16 +16,24 @@
 
 stdenv.mkDerivation rec {
   pname = "tarantool";
-  version = "2.10.4";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     owner = "tarantool";
     repo = "tarantool";
     tag = version;
-    hash = "sha256-yCRU5IxC6gNS+O2KYtKWjFk35EHkBnnzWy5UnyuB9f4=";
+    hash = "sha256-NU+0R07Qrnew7+HeeJu6QnGfktEXFRxSZFwl48vjGZE=";
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    cat <<'EOF' > third_party/luajit/test/cmake/GetLinuxDistro.cmake
+    macro(GetLinuxDistro output)
+      set(''${output} linux)
+    endmacro()
+    EOF
+  '';
+
   buildInputs = [
     nghttp2
     git
@@ -37,7 +46,18 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [ gbenchmark ];
 
-  nativeBuildInputs = [ cmake ];
+  nativeBuildInputs = [
+    autoreconfHook
+    cmake
+  ];
+
+  preAutoreconf = ''
+    pushd third_party/libunwind
+  '';
+
+  postAutoreconf = ''
+    popd
+  '';
 
   cmakeBuildType = "RelWithDebInfo";
 
