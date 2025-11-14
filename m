From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetragon: fix BPF compilation with clang 19
Date: Fri, 14 Nov 2025 23:31:22 +0000
Message-ID: <461758.patch.46b8d9f3b96c@nixpkgs.nixlore.dev>
In-Reply-To: <461758@nixpkgs.nixlore.dev>
References: <461758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461758/commits/46b8d9f3b96cd4932c7e1b4dcc8ab9d63db19a2e
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add -Wno-default-const-init-var-unsafe flag to suppress errors about
uninitialized const variables in BPF code. This issue occurs with newer
versions of clang where BPF_CORE_READ macro expansion creates const
variables that trigger the default-const-init-var-unsafe warning.
---
 pkgs/by-name/te/tetragon/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tetragon/package.nix b/pkgs/by-name/te/tetragon/package.nix
index e2e3434cefa5..75df5af8905f 100644
--- a/pkgs/by-name/te/tetragon/package.nix
+++ b/pkgs/by-name/te/tetragon/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     LOCAL_CLANG = 1;
     LOCAL_CLANG_FORMAT = 1;
-    NIX_CFLAGS_COMPILE = "-fno-stack-protector -Qunused-arguments";
+    NIX_CFLAGS_COMPILE = "-fno-stack-protector -Qunused-arguments -Wno-default-const-init-var-unsafe";
   };
 
   buildPhase = ''
