From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] highlight-assertions: drop
Date: Sun, 15 Feb 2026 21:22:41 +0000
Message-ID: <490832.patch.d9fa1daee396@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/d9fa1daee39622356a4a2ad7edd186fcdee31062
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hi/highlight-assertions/package.nix       | 30 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 30 deletions(-)
 delete mode 100644 pkgs/by-name/hi/highlight-assertions/package.nix

diff --git a/pkgs/by-name/hi/highlight-assertions/package.nix b/pkgs/by-name/hi/highlight-assertions/package.nix
deleted file mode 100644
index 903ec69d6243..000000000000
--- a/pkgs/by-name/hi/highlight-assertions/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "highlight-assertions";
-  version = "0.1.7";
-
-  src = fetchFromGitHub {
-    owner = "thehamsta";
-    repo = "highlight-assertions";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-7r8tBJ6JFGUGUsTivzlO23hHiXISajjn2WF12mmbmMg=";
-  };
-
-  cargoHash = "sha256-egrxcnDVKKgk1sL5WNMIR2FPwQbjjMy20VWizcTBEtM=";
-
-  # requires nightly features
-  env.RUSTC_BOOTSTRAP = 1;
-
-  meta = {
-    description = "Tool for unit testing tree sitter highlights for nvim-treesitter";
-    mainProgram = "highlight-assertions";
-    homepage = "https://github.com/thehamsta/highlight-assertions";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b61e484d5466..366201636d45 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -968,6 +968,7 @@ mapAliases {
   hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
+  highlight-assertions = throw "'highlight-assertions' has been removed as it has been unmaintained upstream since March 2023"; # Added 2026-02-15
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
