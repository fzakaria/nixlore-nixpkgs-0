From: "connerohnesorge" <proohnesorgeco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.hyperscan: link against libcrypto
Date: Fri, 13 Nov 2026 09:40:36 +0000
Message-ID: <587580.patch.666df3e07fc1@nixpkgs.nixlore.dev>
In-Reply-To: <587580@nixpkgs.nixlore.dev>
References: <587580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587580/commits/666df3e07fc1c3c61af25e07b64847d3cdf5b746
X-GitHub-Login: connerohnesorge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hyperscan 5.4.2.1 uses OpenSSL for database HMAC verification. The static
libhs.a does not carry that dependency, so the extension fails to import
with an undefined CRYPTO_memcmp symbol.

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit bee52d2fb86fa0f6b5d4fc32dad032b9e2cc563c)
---
 pkgs/development/python-modules/hyperscan/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/hyperscan/default.nix b/pkgs/development/python-modules/hyperscan/default.nix
index e6075d20ef78..a66d695c16ae 100644
--- a/pkgs/development/python-modules/hyperscan/default.nix
+++ b/pkgs/development/python-modules/hyperscan/default.nix
@@ -6,6 +6,7 @@
   symlinkJoin,
   cmake,
   ninja,
+  openssl,
   pathspec,
   pcre,
   scikit-build-core,
@@ -35,8 +36,16 @@ buildPythonPackage rec {
 
   env.CMAKE_ARGS = "-DHS_SRC_ROOT=${pkgs.hyperscan.src} -DHS_BUILD_LIB_ROOT=${lib-deps}/lib";
 
+  # hyperscan >= 5.4.2.1 uses OpenSSL for database HMAC, but libhs.a does not
+  # carry the dependency, so link the extension against libcrypto explicitly.
+  postPatch = ''
+    echo 'target_link_libraries(''${HS_EXT_NAME} PRIVATE crypto)' >> CMakeLists.txt
+  '';
+
   dontUseCmakeConfigure = true;
 
+  buildInputs = [ openssl ];
+
   build-system = [
     cmake
     pathspec
