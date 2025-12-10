From: "Riccardo Mazzarini" <me@noib3.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRustCrate: conditionally add `cargo` and `jq` based on `workspace_member`
Date: Wed, 10 Dec 2025 13:37:50 +0000
Message-ID: <469594.patch.313578ef73c4@nixpkgs.nixlore.dev>
In-Reply-To: <469594@nixpkgs.nixlore.dev>
References: <469594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469594/commits/313578ef73c4340f0499c5a1c9e51bad372d01ba
X-GitHub-Login: noib3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both inputs are only used in the `matching_cargo_toml_path()` function
at
https://github.com/NixOS/nixpkgs/blob/fbca8684c506398b441af601e2b5a02a7d9fa525/pkgs/build-support/rust/build-rust-crate/lib.sh#L172-L174,
which is in turn only called at
https://github.com/NixOS/nixpkgs/blob/fbca8684c506398b441af601e2b5a02a7d9fa525/pkgs/build-support/rust/build-rust-crate/configure-crate.nix#L62-L64
if the user sets `workspace_member` to `null`.
---
 pkgs/build-support/rust/build-rust-crate/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
index c931d920d191..efbc9a56fbf7 100644
--- a/pkgs/build-support/rust/build-rust-crate/default.nix
+++ b/pkgs/build-support/rust/build-rust-crate/default.nix
@@ -299,6 +299,8 @@ lib.makeOverridable
         depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
         nativeBuildInputs = [
           rust
+        ]
+        ++ lib.optionals (workspace_member == null) [
           cargo
           jq
         ]
