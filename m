From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zee: don't use vendored libgit2
Date: Wed, 07 Oct 2026 00:13:02 +0000
Message-ID: <571112.patch.089b304cf234@nixpkgs.nixlore.dev>
In-Reply-To: <571112@nixpkgs.nixlore.dev>
References: <571112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571112/commits/089b304cf2341bd7a8599d62841cf853a39e8874
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zee/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ze/zee/package.nix b/pkgs/by-name/ze/zee/package.nix
index 903e82a6fad9..61a6883a9d42 100644
--- a/pkgs/by-name/ze/zee/package.nix
+++ b/pkgs/by-name/ze/zee/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  libgit2,
   stdenv, # for meta.broken
 }:
 
@@ -27,12 +28,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    libgit2
+  ];
+
+  env = {
+    # disable downloading and building the tree-sitter grammars at build time
+    # grammars can be configured in a config file and installed with `zee --build`
+    # see https://github.com/zee-editor/zee#syntax-highlighting
+    ZEE_DISABLE_GRAMMAR_BUILD = 1;
 
-  # disable downloading and building the tree-sitter grammars at build time
-  # grammars can be configured in a config file and installed with `zee --build`
-  # see https://github.com/zee-editor/zee#syntax-highlighting
-  env.ZEE_DISABLE_GRAMMAR_BUILD = 1;
+    LIBGIT2_NO_VENDOR = 1;
+  };
 
   meta = {
     # last successful hydra build on darwin was in 2024
