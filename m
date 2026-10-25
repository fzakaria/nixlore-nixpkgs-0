From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hello: fix build for WASI
Date: Sun, 25 Oct 2026 21:19:50 +0000
Message-ID: <578984.patch.edf68ddd1d67@nixpkgs.nixlore.dev>
In-Reply-To: <578984@nixpkgs.nixlore.dev>
References: <578984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578984/commits/edf68ddd1d671dd39e6b1f2766a83f6665bcf9a1
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gnulib compiles its `getdtablesize` replacement for WASI, but the replacement uses `getrlimit`, which WASI does not have. Hello does not call `getdtablesize`, thus set the `configure` cache variables to not compile the replacement.

Assisted-by: Claude:claude-opus-5-5
Claude-Session: https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk
---
 pkgs/by-name/he/hello/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/he/hello/package.nix b/pkgs/by-name/he/hello/package.nix
index 6bc565738500..bb46b6ba80ea 100644
--- a/pkgs/by-name/he/hello/package.nix
+++ b/pkgs/by-name/he/hello/package.nix
@@ -36,6 +36,14 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
   ];
 
+  # WASI has no `getdtablesize`. The gnulib replacement uses `getrlimit`, which WASI also does not have.
+  # Hello does not call `getdtablesize`, thus tell `configure` that it exists to not compile the replacement.
+  configureFlags = lib.optionals stdenv.hostPlatform.isWasi [
+    "ac_cv_func_getdtablesize=yes"
+    "ac_cv_have_decl_getdtablesize=yes"
+    "gl_cv_func_getdtablesize_works=yes"
+  ];
+
   doCheck = true;
 
   doInstallCheck = true;
