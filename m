From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neverest: drop
Date: Tue, 05 May 2026 15:39:17 +0000
Message-ID: <516917.patch.d492a5bee9a2@nixpkgs.nixlore.dev>
In-Reply-To: <516917@nixpkgs.nixlore.dev>
References: <516917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516917/commits/d492a5bee9a260b33c1f892fd7ae6cb3b6dd9c59
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neverest/package.nix | 65 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 2 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/ne/neverest/package.nix

diff --git a/pkgs/by-name/ne/neverest/package.nix b/pkgs/by-name/ne/neverest/package.nix
deleted file mode 100644
index 9513d3c6fe53..000000000000
--- a/pkgs/by-name/ne/neverest/package.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  stdenv,
-  pkg-config,
-  installShellFiles,
-  installShellCompletions ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  installManPages ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  notmuch,
-  buildNoDefaultFeatures ? false,
-  buildFeatures ? [ ],
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  # Learn more about available cargo features at:
-  #  - <https://pimalaya.org/neverest/cli/latest/installation.html#cargo>
-  #  - <https://git.sr.ht/~soywod/neverest-cli/tree/master/item/Cargo.toml#L18>
-  inherit buildNoDefaultFeatures buildFeatures;
-
-  pname = "neverest";
-  version = "1.0.0-beta";
-
-  src = fetchFromGitHub {
-    owner = "pimalaya";
-    repo = "neverest";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-3PSJyhxrOCiuHUeVHO77+NecnI5fN5EZfPhYizuYvtE=";
-  };
-
-  cargoHash = "sha256-K+LKRokfE8i4Huti0aQm4UrpConTcxVwJ2DyeOLjNKA=";
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ lib.optional (installManPages || installShellCompletions) installShellFiles;
-
-  buildInputs = lib.optional (builtins.elem "notmuch" buildFeatures) notmuch;
-
-  # TODO: unit tests temporarily broken, remove this line for the next
-  # beta.2 release
-  doCheck = false;
-
-  postInstall =
-    lib.optionalString installManPages ''
-      mkdir -p $out/man
-      $out/bin/neverest man $out/man
-      installManPage $out/man/*
-    ''
-    + lib.optionalString installShellCompletions ''
-      installShellCompletion --cmd neverest \
-        --bash <($out/bin/neverest completion bash) \
-        --fish <($out/bin/neverest completion fish) \
-        --zsh <($out/bin/neverest completion zsh)
-    '';
-
-  meta = {
-    description = "CLI to synchronize, backup and restore emails";
-    mainProgram = "neverest";
-    homepage = "https://pimalaya.org/neverest/cli/v${finalAttrs.version}/";
-    changelog = "https://git.sr.ht/~soywod/neverest-cli/tree/v${finalAttrs.version}/item/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ soywod ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d04309901da9..eae337731dd6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1475,6 +1475,7 @@ mapAliases {
   netsurf.nsgenbind = throw "'netsurf.nsgenbind' has been renamed to/replaced by 'nsgenbind'"; # Converted to throw 2025-10-27
   nettools = net-tools; # Added 2025-06-11
   networkmanager_strongswan = networkmanager-strongswan; # Added 2025-06-29
+  neverest = throw "'neverest' has been removed due to being unmaintained upstream and broken"; # Added 2026-05-05
   newlib-nanoCross = throw "'newlib-nanoCross' has been renamed to/replaced by 'newlib-nano'"; # Converted to throw 2025-10-27
   newlibCross = throw "'newlibCross' has been renamed to/replaced by 'newlib'"; # Converted to throw 2025-10-27
   newt-go = fosrl-newt; # Added 2025-06-24
