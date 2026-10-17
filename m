From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] buildRustPackage: warn if strictDeps or __structuredAttrs are redundantly set
Date: Sat, 17 Oct 2026 16:00:42 +0000
Message-ID: <575311.patch.284c89edad86@nixpkgs.nixlore.dev>
In-Reply-To: <575311@nixpkgs.nixlore.dev>
References: <575311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575311/commits/284c89edad864f518edce16a632a5943b940802c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rust/build-rust-package/default.nix             | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
index 6a75fe8b16f4..a1d84bc25f55 100644
--- a/pkgs/build-support/rust/build-rust-package/default.nix
+++ b/pkgs/build-support/rust/build-rust-package/default.nix
@@ -175,8 +175,17 @@ lib.extendMkDerivation {
 
       doCheck = args.doCheck or true;
 
-      strictDeps = true;
-      inherit __structuredAttrs;
+      strictDeps =
+        if args ? strictDeps then
+          lib.warn "Explicitly setting `strictDeps = ${if args.strictDeps then "true" else "false"};` for Rust package ${args.name or "${finalAttrs.pname}-${finalAttrs.version}"} is inconsequential. `strictDeps` is always true." true
+        else
+          true;
+
+      __structuredAttrs =
+        if args.__structuredAttrs or false then
+          lib.warn "Explicitly setting `__structuredAttrs = true;` for Rust package ${args.name or "${finalAttrs.pname}-${finalAttrs.version}"} is redundant" __structuredAttrs
+        else
+          __structuredAttrs;
 
       meta = meta // {
         badPlatforms = meta.badPlatforms or [ ] ++ rustc.badTargetPlatforms;
