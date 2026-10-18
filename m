From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azure-sdk-for-cpp.security-attestation: fix build
Date: Sun, 18 Oct 2026 17:35:43 +0000
Message-ID: <575678.patch.5fe35009de9c@nixpkgs.nixlore.dev>
In-Reply-To: <575678@nixpkgs.nixlore.dev>
References: <575678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575678/commits/5fe35009de9ca56b3e988bf9fe29c15c6c445677
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

crypto.hpp uses uint8_t without including <cstdint>, which GCC 15+ no
longer pulls in transitively. Apply the upstream fix.

Assisted-by: claude-opus-5-5
---
 .../azure-sdk-for-cpp/security-attestation.nix        | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
index 94f861247c1a..acbc93259f01 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/security-attestation.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   ninja,
   core,
@@ -24,6 +25,16 @@ stdenv.mkDerivation (finalAttrs: {
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/attestation/azure-security-attestation";
 
+  patches = [
+    # Fix missing <cstdint> include with GCC 15+
+    (fetchpatch {
+      url = "https://github.com/Azure/azure-sdk-for-cpp/commit/9a4ecb7e1b566872db0ea6c0eba736fd8a1d543c.patch";
+      relative = "sdk/attestation/azure-security-attestation";
+      excludes = [ "CHANGELOG.md" ];
+      hash = "sha256-zCujkiOnLUs3PG1vQUBjUvbvwcwPapf4EVjEaLyO1a4=";
+    })
+  ];
+
   postPatch = ''
     sed -i '/CMAKE_CXX_STANDARD/d' CMakeLists.txt
     substituteInPlace src/private/crypto/openssl/openssl_helpers.hpp \
