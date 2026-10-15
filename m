From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highlight-assertions: drop
Date: Thu, 15 Oct 2026 20:04:05 +0000
Message-ID: <574581.patch.4ac4188b950d@nixpkgs.nixlore.dev>
In-Reply-To: <574581@nixpkgs.nixlore.dev>
References: <574581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574581/commits/4ac4188b950d2e022d52b1f51c3117b7c9d53ced
X-GitHub-Login: jackrosenberg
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
index c26d8f45c984..239f32fb6bb6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1175,6 +1175,7 @@ mapAliases {
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
   hifiscan = throw "'hifiscan' has been removed due to being archived upstream."; # Added 2026-08-22
+  highlight-assertions = throw "'highlight-assertions' has been removed due to lack of upstream maintenance."; # Added 2026-10-15
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
   hiraeth = throw "hiraeth has been removed due to being unmaintained upstream";
