From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] buildRustPackage: enable structuredAttrs by default
Date: Sat, 17 Oct 2026 15:07:24 +0000
Message-ID: <575297.patch.6f7727d4a209@nixpkgs.nixlore.dev>
In-Reply-To: <575297@nixpkgs.nixlore.dev>
References: <575297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575297/commits/6f7727d4a209764e5d3fef3ddbcfc82314a072d8
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 4239fac61b13..af27914ac405 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -69,6 +69,8 @@ lib.extendMkDerivation {
 
       depsExtraArgs ? { },
 
+      __structuredAttrs ? true,
+
       # Needed to `pushd`/`popd` into a subdir of a tarball if this subdir
       # contains a Cargo.toml, but isn't part of a workspace (which is e.g. the
       # case for `rustfmt`/etc from the `rust-sources).
@@ -169,6 +171,7 @@ lib.extendMkDerivation {
       doCheck = args.doCheck or true;
 
       strictDeps = true;
+      inherit __structuredAttrs;
 
       meta = meta // {
         badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
