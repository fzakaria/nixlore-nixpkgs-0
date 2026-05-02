From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustc-unwrapped: fix cross compilation
Date: Sat, 02 May 2026 01:32:04 +0000
Message-ID: <515697.patch.1493e4cd9f19@nixpkgs.nixlore.dev>
In-Reply-To: <515697@nixpkgs.nixlore.dev>
References: <515697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515697/commits/1493e4cd9f191402c1ec79f4224426392936180e
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `--set=change-id=ignore` to the configure flags, so we avoid the
warning about change-id being unset. We don't need it, as we don't reuse
`bootstrap.toml` files.
---
 pkgs/development/compilers/rust/rustc.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
index cf86b5412571..f8b703a98260 100644
--- a/pkgs/development/compilers/rust/rustc.nix
+++ b/pkgs/development/compilers/rust/rustc.nix
@@ -142,6 +142,9 @@ stdenv.mkDerivation (finalAttrs: {
       "--tools=rustc,rustdoc,rust-analyzer-proc-macro-srv"
       "--enable-rpath"
       "--enable-vendor"
+      # ignore the change tracking system, as we generate a new bootstrap.toml
+      # every time we build rust, so no need to track changes.
+      "--set=change-id=ignore"
       # For Nixpkgs it makes more sense to use stdenv's linker than
       # letting rustc build its own.
       "--disable-lld"
