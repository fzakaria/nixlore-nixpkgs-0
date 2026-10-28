From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ctranslate2: skip cpuinfo test on aarch64-linux
Date: Wed, 28 Oct 2026 09:12:22 +0000
Message-ID: <579978.patch.d06dbc66ecce@nixpkgs.nixlore.dev>
In-Reply-To: <579978@nixpkgs.nixlore.dev>
References: <579978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579978/commits/d06dbc66ecceba947bd4c50c3864f98410a6ea4c
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails in the sandbox since 4.8.4, like test_torch_variables.
---
 pkgs/development/python-modules/ctranslate2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/ctranslate2/default.nix b/pkgs/development/python-modules/ctranslate2/default.nix
index 11eb19cf4f26..7047265cd1c9 100644
--- a/pkgs/development/python-modules/ctranslate2/default.nix
+++ b/pkgs/development/python-modules/ctranslate2/default.nix
@@ -71,6 +71,7 @@ buildPythonPackage rec {
     lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
       # RuntimeError: Failed to initialize cpuinfo!"
       "test_torch_variables"
+      "test_float32_float16_and_independent_chunks"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # Fatal Python error: Aborted
