From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromaprint: gate `BUILD_TESTS` behind `doCheck`
Date: Tue, 07 Oct 2025 05:41:03 +0000
Message-ID: <449362.patch.5ba8e428ff70@nixpkgs.nixlore.dev>
In-Reply-To: <449362@nixpkgs.nixlore.dev>
References: <449362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449362/commits/5ba8e428ff7073b6e43352d6c9ad12a0d53e03ef
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream now invokes `tests/all_tests` as part of the same target
used to build tests; the only supported way to not run tests is
to also not build them.
---
 pkgs/by-name/ch/chromaprint/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index d0c7fe4bbef4..89674dc9f6a0 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -53,6 +53,10 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "BUILD_EXAMPLES" withExamples)
     (lib.cmakeBool "BUILD_TOOLS" withTools)
+  ]
+  ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
+    # special-cased to avoid a mass-rebuild: remove from `lib.optionals` as part of next update
+    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
   ];
 
   passthru = {
