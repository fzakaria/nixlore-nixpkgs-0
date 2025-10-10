From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdoutisatty: fix build, bump cmake minimum
Date: Fri, 10 Oct 2025 07:49:05 +0000
Message-ID: <450597.patch.8ccdb28e27ef@nixpkgs.nixlore.dev>
In-Reply-To: <450597@nixpkgs.nixlore.dev>
References: <450597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450597/commits/8ccdb28e27ef84754fbc0fe973493698d3ed5105
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... with flag: -DCMAKE_POLICY_VERSION_MINIMUM=3.5
---
 pkgs/by-name/st/stdoutisatty/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/st/stdoutisatty/package.nix b/pkgs/by-name/st/stdoutisatty/package.nix
index f99476c57a9f..cc12628b5c67 100644
--- a/pkgs/by-name/st/stdoutisatty/package.nix
+++ b/pkgs/by-name/st/stdoutisatty/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     # must specify the full path to `libstdoutisatty.so` in the nix store
     (lib.cmakeFeature "CMAKE_C_FLAGS" "-DLIB_FILE='\"${placeholder "out"}/lib/libstdoutisatty.so\"'")
+    # "Compatibility with CMake < 3.5 has been removed from CMake"
+    # "Compatibility with CMake < 3.10 will be removed from a future version of CMake"
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.10"
   ];
 
   passthru = {
