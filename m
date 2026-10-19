From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rye: drop
Date: Mon, 19 Oct 2026 08:30:37 +0000
Message-ID: <575883.patch.20b57a427724@nixpkgs.nixlore.dev>
In-Reply-To: <575883@nixpkgs.nixlore.dev>
References: <575883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575883/commits/20b57a427724af92b7cf0662e1c9eb83df292204
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ry/rye/package.nix | 110 --------------------------------
 pkgs/top-level/aliases.nix      |   1 +
 2 files changed, 1 insertion(+), 110 deletions(-)
 delete mode 100644 pkgs/by-name/ry/rye/package.nix

diff --git a/pkgs/by-name/ry/rye/package.nix b/pkgs/by-name/ry/rye/package.nix
deleted file mode 100644
index 64886fce6883..000000000000
--- a/pkgs/by-name/ry/rye/package.nix
+++ /dev/null
@@ -1,110 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-
-  # nativeBuildInputs
-  installShellFiles,
-  pkg-config,
-
-  # buildInputs
-  openssl,
-  stdenv,
-
-  buildPackages,
-  versionCheckHook,
-
-  # passthru
-  nix-update-script,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "rye";
-  version = "0.44.0";
-
-  src = fetchFromGitHub {
-    owner = "astral-sh";
-    repo = "rye";
-    tag = finalAttrs.version;
-    hash = "sha256-K9xad5Odza0Oxz49yMJjqpfh3cCgmWnbAlv069fHV6Q=";
-  };
-
-  cargoHash = "sha256-+gFa8hruXIweFm24XvfhqXZxNLAYKVNX+xBSCdAk54A=";
-
-  env = {
-    OPENSSL_NO_VENDOR = 1;
-  };
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [
-    openssl
-  ];
-
-  postInstall =
-    let
-      emulator = stdenv.hostPlatform.emulator buildPackages;
-    in
-    ''
-      installShellCompletion --cmd rye \
-        --bash <(${emulator} $out/bin/rye self completion -s bash) \
-        --fish <(${emulator} $out/bin/rye self completion -s fish) \
-        --zsh <(${emulator} $out/bin/rye self completion -s zsh)
-    '';
-
-  checkFlags = [
-    "--skip=utils::test_is_inside_git_work_tree"
-
-    # The following require internet access to fetch a python binary
-    "--skip=test_add_and_sync_no_auto_sync"
-    "--skip=test_add_autosync"
-    "--skip=test_add_dev"
-    "--skip=test_add_explicit_version_or_url"
-    "--skip=test_add_flask"
-    "--skip=test_add_from_find_links"
-    "--skip=test_autosync_remember"
-    "--skip=test_basic_list"
-    "--skip=test_basic_script"
-    "--skip=test_basic_tool_behavior"
-    "--skip=test_config_empty"
-    "--skip=test_config_get_set_multiple"
-    "--skip=test_config_incompatible_format_and_show_path"
-    "--skip=test_config_save_missing_folder"
-    "--skip=test_config_show_path"
-    "--skip=test_dotenv"
-    "--skip=test_empty_sync"
-    "--skip=test_exclude_hashes"
-    "--skip=test_fetch"
-    "--skip=test_generate_hashes"
-    "--skip=test_init_default"
-    "--skip=test_init_lib"
-    "--skip=test_init_script"
-    "--skip=test_lint_and_format"
-    "--skip=test_list_never_overwrite"
-    "--skip=test_list_not_rye_managed"
-    "--skip=test_lockfile"
-    "--skip=test_publish_outside_project"
-    "--skip=test_version"
-  ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Tool to easily manage python dependencies and environments";
-    homepage = "https://github.com/astral-sh/rye";
-    changelog = "https://github.com/astral-sh/rye/releases/tag/${finalAttrs.version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    mainProgram = "rye";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1129652f47bb..22b0f2e4393a 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2357,6 +2357,7 @@ mapAliases {
   rustc-wasm32 = throw "'rustc-wasm32' has been renamed to/replaced by 'rustc'"; # Converted to throw 2025-10-27
   rustic-rs = throw "'rustic-rs' has been renamed to/replaced by 'rustic'"; # Converted to throw 2025-10-27
   rx = throw "'rx' has been dropped due to being broken since September 2025, with no complaints by any users of the package."; # Added 2026-04-05
+  rye = throw "'rye' has been removed as it is archived upstream; use 'uv' instead"; # Added 2026-10-19
   rymcast = throw "'rymcast' has been removed because it depended on the removed webkitgtk_4_0 and has been marked broken since October 2025"; # Added 2026-06-26
   ryujinx = throw "'ryujinx' has been replaced by 'ryubing' as the new upstream"; # Added 2025-07-30
   ryujinx-greemdev = throw "'ryujinx-greemdev' has been renamed to/replaced by 'ryubing'"; # Converted to throw 2025-10-27
