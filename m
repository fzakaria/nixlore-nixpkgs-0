From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hmm: drop
Date: Sun, 15 Feb 2026 21:22:42 +0000
Message-ID: <490832.patch.89500e8a15df@nixpkgs.nixlore.dev>
In-Reply-To: <490832@nixpkgs.nixlore.dev>
References: <490832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490832/commits/89500e8a15dfaa733dc976987d0e423f13127dbc
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hm/hmm/package.nix               | 36 -------------------
 pkgs/by-name/hm/hmm/rustc-serialize-fix.patch | 16 ---------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/hm/hmm/package.nix
 delete mode 100644 pkgs/by-name/hm/hmm/rustc-serialize-fix.patch

diff --git a/pkgs/by-name/hm/hmm/package.nix b/pkgs/by-name/hm/hmm/package.nix
deleted file mode 100644
index 72e1ed0e5bb9..000000000000
--- a/pkgs/by-name/hm/hmm/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchCrate,
-  perl,
-  writableTmpDirAsHomeHook,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "hmm";
-  version = "0.6.0";
-
-  src = fetchCrate {
-    pname = "hmmcli";
-    inherit (finalAttrs) version;
-    hash = "sha256-WPePzqZ2iGeJ7kzTj8eg7q1JEjw91WY7gViJJ46SLRY=";
-  };
-
-  cargoHash = "sha256-wyuV+jWY7w4VDn314yRkqmeqgRijPb+XgmUiy73U3Zc=";
-
-  nativeCheckInputs = [
-    perl
-    writableTmpDirAsHomeHook
-  ];
-  # FIXME: remove patch when upstream version of rustc-serialize is updated
-  # https://github.com/NixOS/nixpkgs/pull/310673
-  cargoPatches = [ ./rustc-serialize-fix.patch ];
-
-  meta = {
-    description = "Small command-line note-taking app";
-    homepage = "https://github.com/samwho/hmm";
-    changelog = "https://github.com/samwho/hmm/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/by-name/hm/hmm/rustc-serialize-fix.patch b/pkgs/by-name/hm/hmm/rustc-serialize-fix.patch
deleted file mode 100644
index 8d0327e8a457..000000000000
--- a/pkgs/by-name/hm/hmm/rustc-serialize-fix.patch
+++ /dev/null
@@ -1,16 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index b1cc23695b30..ffdeb1c90618 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -996,9 +996,9 @@ dependencies = [
- 
- [[package]]
- name = "rustc-serialize"
--version = "0.3.24"
-+version = "0.3.25"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "dcf128d1287d2ea9d80910b5f1120d0b8eede3fbf1abe91c40d39ea7d51e6fda"
-+checksum = "fe834bc780604f4674073badbad26d7219cadfb4a2275802db12cbae17498401"
- 
- [[package]]
- name = "rustix"
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 366201636d45..c979e7345779 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -971,6 +971,7 @@ mapAliases {
   highlight-assertions = throw "'highlight-assertions' has been removed as it has been unmaintained upstream since March 2023"; # Added 2026-02-15
   himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
   hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
+  hmm = throw "'hmm' has been removed as it has been unmaintained upstream since June 2023"; # Added 2026-02-15
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
   hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
   hors = throw "'hors' has been removed due to being unmaintained upstream"; # Added 2026-05-04
