From: "Bernardo Meurer" <beme@anthropic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] default-crate-overrides: libsqlite3-sys: link system sqlite via pkg-config
Date: Tue, 19 May 2026 16:29:29 +0000
Message-ID: <521991.patch.07ee1360bb36@nixpkgs.nixlore.dev>
In-Reply-To: <521991@nixpkgs.nixlore.dev>
References: <521991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521991/commits/07ee1360bb36a736cb345bca488ed5ea623796c1
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libsqlite3-sys override adds pkg-config and sqlite to the build,
but never sets LIBSQLITE3_SYS_USE_PKG_CONFIG. libsqlite3-sys's build.rs
only routes through pkg-config (build_linked) when that env var is set;
otherwise the `bundled` Cargo feature wins and build.rs compiles the
vendored SQLite C amalgamation, ignoring the system sqlite that this
override goes to the trouble of providing.

This matters in practice because sqlx's `sqlite` feature chain
(sqlite -> sqlx-sqlite/bundled -> libsqlite3-sys/bundled) hard-enables
`bundled`, so for the large class of sqlx-on-sqlite users the existing
override was a silent no-op: pkg-config and sqlite were added to the
closure but never consulted.

Setting the env var is safe even with `bundled` resolved at the Cargo
level. The transitive `bundled_bindings` feature only copies precompiled
Rust bindings from the crate source (no bindgen, no C compilation), and
those bindings are compatible with any system libsqlite3 at least as new
as the crate's bundled copy -- which nixpkgs' sqlite is.

Mirrors the existing libgit2-sys override, which already sets the
analogous LIBGIT2_SYS_USE_PKG_CONFIG.
---
 pkgs/build-support/rust/default-crate-overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
index c28fe180c3e2..e05bf32c35db 100644
--- a/pkgs/build-support/rust/default-crate-overrides.nix
+++ b/pkgs/build-support/rust/default-crate-overrides.nix
@@ -220,6 +220,7 @@
   };
 
   libsqlite3-sys = attrs: {
+    LIBSQLITE3_SYS_USE_PKG_CONFIG = true;
     nativeBuildInputs = [ pkg-config ];
     buildInputs = [ sqlite ];
   };
