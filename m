From: "Rowan Mather" <rowan.m.mather@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Move extraRustcOpts so its contents take precedence
Date: Wed, 15 Oct 2025 11:43:24 +0000
Message-ID: <452224.patch.a4553fa26318@nixpkgs.nixlore.dev>
In-Reply-To: <452224@nixpkgs.nixlore.dev>
References: <452224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452224/commits/a4553fa26318d1bb7d58b4ae8fbe3cb95ca7fe38
X-GitHub-Login: Rowan-Mather
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-crate/build-crate.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
index 24d51ce11382..6ede69097a31 100644
--- a/pkgs/build-support/rust/build-rust-crate/build-crate.nix
+++ b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
@@ -42,7 +42,6 @@ let
     "-Z"
     "unstable-options"
   ]
-  ++ extraRustcOpts
   # since rustc 1.42 the "proc_macro" crate is part of the default crate prelude
   # https://github.com/rust-lang/cargo/commit/4d64eb99a4#diff-7f98585dbf9d30aa100c8318e2c77e79R1021-R1022
   ++ lib.optional (lib.elem "proc-macro" crateType) "--extern proc_macro"
@@ -51,7 +50,10 @@ let
       "-C linker=${rustc.llvmPackages.lld}/bin/lld"
   ++ lib.optional (
     stdenv.hasCC && stdenv.hostPlatform.linker != "lld"
-  ) "-C linker=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc";
+  ) "-C linker=${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"
+
+  # Leave extra options at the bottom
+  ++ extraRustcOpts;
   rustcMeta = "-C metadata=${metadata} -C extra-filename=-${metadata}";
 
   # build the final rustc arguments that can be different between different
