From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile: fix build with gcc15
Date: Mon, 29 Sep 2025 16:54:30 +0000
Message-ID: <447233.patch.cda607488627@nixpkgs.nixlore.dev>
In-Reply-To: <447233@nixpkgs.nixlore.dev>
References: <447233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447233/commits/cda6074886277d5fd80ae5121958356f08106190
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add "-std=gnu17" to `env.NIX_CFLAGS_COMPILE`

Fixes build failure with gcc15:
```
backtrace.c: In function 'scm_init_backtrace':
backtrace.c:329:51: error: passing argument 5 of 'scm_c_define_gsubr'
from incompatible pointer type [-Wincompatible-pointer-types]
329 |   scm_c_define_gsubr ("print-exception", 4, 0, 0, boot_print_exception);
    |                                                   ^~~~~~~~~~~~~~~~~~~~
    |                                                   |
    |                                                   struct scm_unused_struct * (*)(struct scm_unused_struct *,
struct scm_unused_struct *, struct scm_unused_struct *, struct scm_unused_struct *)
In file included from backtrace.c:41:
gsubr.h:72:71: note: expected 'scm_t_subr'
{aka 'struct scm_unused_struct * (*)(void)'} but argument is of type
'struct scm_unused_struct * (*)(struct scm_unused_struct *, struct
scm_unused_struct *, struct scm_unused_struct *, struct scm_unused_struct *)'
   72 |                                 int req, int opt, int rst, scm_t_subr fcn);
      |                                                            ~~~~~~~~~~~^~~
backtrace.c:66:1: note: 'boot_print_exception' declared here
   66 | boot_print_exception (SCM port, SCM frame, SCM key, SCM args)
      | ^~~~~~~~~~~~~~~~~~~~
```
---
 pkgs/development/interpreters/guile/3.0.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
index d3bf1518868c..979c1acb5671 100644
--- a/pkgs/development/interpreters/guile/3.0.nix
+++ b/pkgs/development/interpreters/guile/3.0.nix
@@ -126,6 +126,9 @@ builder rec {
   #  https://github.com/NixOS/nixpkgs/pull/160051#issuecomment-1046193028
   ++ lib.optional (stdenv.hostPlatform.isDarwin) "--disable-lto";
 
+  # Fix build with gcc15
+  env.NIX_CFLAGS_COMPILE = toString [ "-std=gnu17" ];
+
   postInstall = ''
     wrapProgram $out/bin/guile-snarf --prefix PATH : "${gawk}/bin"
   ''
