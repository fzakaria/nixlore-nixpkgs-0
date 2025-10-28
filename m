From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sbcl: fix test failures in Darwin sandbox
Date: Tue, 28 Oct 2025 19:21:53 +0000
Message-ID: <456541.patch.5c92e83cc509@nixpkgs.nixlore.dev>
In-Reply-To: <456541@nixpkgs.nixlore.dev>
References: <456541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456541/commits/5c92e83cc509d034b328787746d9c67c830dacad
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 637e474a500d..389b50c4bca3 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -154,6 +154,10 @@ stdenv.mkDerivation (self: {
       # Fail intermittently
       "gc.impure.lisp"
       "threads.pure.lisp"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      # Fails in sandbox
+      "sb-posix.impure.lisp"
     ];
 
   patches =
@@ -288,6 +292,8 @@ stdenv.mkDerivation (self: {
     ''
   );
 
+  __darwinAllowLocalNetworking = true;
+
   meta = with lib; {
     description = "Common Lisp compiler";
     homepage = "https://sbcl.org";
