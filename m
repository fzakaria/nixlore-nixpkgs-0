From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_json=5Fc:_don=E2=80=99t_build_apps?=
Date: Tue, 16 Sep 2025 03:41:48 +0000
Message-ID: <443327.patch.bf2502796c7d@nixpkgs.nixlore.dev>
In-Reply-To: <443327@nixpkgs.nixlore.dev>
References: <443327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443327/commits/bf2502796c7dd08df0c9ddd67591d421e9592ed3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We never installed these anyway, and they didn’t bump the CMake version
in them along with the main file.

Fixes the build with CMake 4.
---
 pkgs/by-name/js/json_c/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/js/json_c/package.nix b/pkgs/by-name/js/json_c/package.nix
index b224da20070f..04022602426d 100644
--- a/pkgs/by-name/js/json_c/package.nix
+++ b/pkgs/by-name/js/json_c/package.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
 
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_APPS" false)
+  ];
+
   meta = with lib; {
     description = "JSON implementation in C";
     longDescription = ''
