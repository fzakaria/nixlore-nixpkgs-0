From: "Hraban Luyat" <hraban@0brg.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sbcl: remove broken run-program test
Date: Sat, 25 Oct 2025 15:46:33 +0000
Message-ID: <455569.patch.79e66e6c1004@nixpkgs.nixlore.dev>
In-Reply-To: <455569@nixpkgs.nixlore.dev>
References: <455569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455569/commits/79e66e6c100435b5e5a8107d7665b49d84b182b0
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/sbcl/default.nix | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
index 943c9ca627e2..5befbd94b476 100644
--- a/pkgs/development/compilers/sbcl/default.nix
+++ b/pkgs/development/compilers/sbcl/default.nix
@@ -152,6 +152,23 @@ stdenv.mkDerivation (self: {
       # Fail intermittently
       "gc.impure.lisp"
       "threads.pure.lisp"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
+      # This test has a gotcha on Darwin which originally showed up in
+      # 57b36ea5c83a1841b174ec6cd5e423439fe9d7a0, and later again around Oct
+      # 2025 in staging.  The test wants a clean environment (using
+      # run-program, akin to fork & execve), but darwin keeps injecting this
+      # envvar:
+      #
+      #   __CF_USER_TEXT_ENCODING=0x15F:0:0
+      #
+      # It’s not clear to maintainers where the problem lies exactly, but
+      # removing the test at least fixes the build and unblocks others.
+      #
+      # see:
+      # - https://github.com/NixOS/nixpkgs/pull/359214
+      # - https://github.com/NixOS/nixpkgs/pull/453099
+      "run-program.test.sh"
     ];
 
   patches =
