From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: minor cleaning
Date: Thu, 21 Aug 2025 13:32:34 +0000
Message-ID: <435577.patch.f5037e8321c0@nixpkgs.nixlore.dev>
In-Reply-To: <435577@nixpkgs.nixlore.dev>
References: <435577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435577/commits/f5037e8321c05e63c9efb719d45c90d898dfa6e0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/rerun/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index d5ffb129de56..acf6d0799335 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -107,10 +107,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env =
     let
       inherit (llvmPackages) clang-unwrapped;
-      major-version = builtins.head (builtins.splitVersion clang-unwrapped.version);
+      majorVersion = lib.versions.major clang-unwrapped.version;
+
       # resource dir + builtins from the unwrapped clang
-      resourceDir = "${lib.getLib clang-unwrapped}/lib/clang/${major-version}";
-      includeDir = "${lib.getLib llvmPackages.libclang}/lib/clang/${major-version}/include";
+      resourceDir = "${lib.getLib clang-unwrapped}/lib/clang/${majorVersion}";
+      includeDir = "${lib.getLib llvmPackages.libclang}/lib/clang/${majorVersion}/include";
     in
     {
       CC_wasm32_unknown_unknown = lib.getExe clang-unwrapped;
