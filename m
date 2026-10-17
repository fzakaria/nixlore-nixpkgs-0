From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] buildRustPackage: enable structuredAttrs by default
Date: Sat, 17 Oct 2026 16:00:41 +0000
Message-ID: <575311.patch.f96893aa0b7b@nixpkgs.nixlore.dev>
In-Reply-To: <575311@nixpkgs.nixlore.dev>
References: <575311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575311/commits/f96893aa0b7bb7cdb560ce8393588a1ac7c00e85
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/build-rust-package/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index be511e775784..6a75fe8b16f4 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -70,6 +70,8 @@ lib.extendMkDerivation {
 
       depsExtraArgs ? { },
 
+      __structuredAttrs ? true,
+
       # Needed to `pushd`/`popd` into a subdir of a tarball if this subdir
       # contains a Cargo.toml, but isn't part of a workspace (which is e.g. the
       # case for `rustfmt`/etc from the `rust-sources).
@@ -174,6 +176,7 @@ lib.extendMkDerivation {
       doCheck = args.doCheck or true;
 
       strictDeps = true;
+      inherit __structuredAttrs;
 
       meta = meta // {
         badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
