From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-lovelace-modules.card-mod: drop in favor of uix
Date: Fri, 23 Oct 2026 11:14:04 +0000
Message-ID: <577766.patch.62b6fe8e2039@nixpkgs.nixlore.dev>
In-Reply-To: <577766@nixpkgs.nixlore.dev>
References: <577766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577766/commits/62b6fe8e20392d71aba02dc60b31e6a1a94bf1bf
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 +
 .../custom-lovelace-modules/aliases.nix       |  1 +
 .../card-mod/package.nix                      | 38 -------------------
 3 files changed, 3 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index cd1e79d133fb..7a7df71c1000 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -95,6 +95,8 @@
 
 - `databricks-cli` has been updated from `0.290.2` to `1.x.x`, the first major release. OAuth tokens for interactive logins (`auth_type = databricks-cli`) are now stored in the OS-native secure store by default (Secret Service on Linux) instead of `~/.databricks/token-cache.json`; cached tokens from older versions are not migrated, so run `databricks auth login` once per profile after upgrading. To keep the previous file-backed storage, set `DATABRICKS_AUTH_STORAGE=plaintext` or add `auth_storage = plaintext` under `[__settings__]` in `~/.databrickscfg`. Additionally, the `vector_search_endpoints` DABs resource renamed `min_qps` to `target_qps` (and the `vector-search-endpoints` command renamed `--min-qps` to `--target-qps`). See the [upstream changelog](https://github.com/databricks/cli/blob/main/CHANGELOG.md) for details.
 
+- `home-assistant-custom-lovelace-modules.card-mod` has been removed in favor of its successor [UIX](https://github.com/Lint-Free-Technology/uix), which is packaged as `home-assistant-custom-components.uix`. Since UIX is an integration rather than a Lovelace module, move it from `services.home-assistant.customLovelaceModules` to `services.home-assistant.customComponents`. Existing `card_mod:` configuration keeps working.
+
 - `mermaid-cli` has been updated to 12.0.0, which changes default diagram themes and layouts.
   To keep the previous appearance, set `layout: dagre`, `theme: default`, and `look: classic` in the Mermaid configuration.
   The `--width` and `--height` options have been replaced by `--size`.
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix
index 6d033f72a9d3..7c945a26d334 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/aliases.nix
@@ -3,5 +3,6 @@
 _self: {
   # keep-sorted start case=no numeric=yes block=yes
 
+  card-mod = throw "home-assistant-custom-lovelace-modules.card-mod has been removed in favor of its successor UIX. Remove it from `services.home-assistant.customLovelaceModules` and add `home-assistant-custom-components.uix` to `services.home-assistant.customComponents` instead. Existing `card_mod:` configuration keeps working."; # Added 2026-10-23
   # keep-sorted end
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix
deleted file mode 100644
index 19f30f3ba278..000000000000
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/card-mod/package.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-}:
-
-buildNpmPackage rec {
-  pname = "lovelace-card-mod";
-  version = "4.2.1-202604";
-
-  src = fetchFromGitHub {
-    owner = "thomasloven";
-    repo = "lovelace-card-mod";
-    rev = "v${version}";
-    hash = "sha256-56nGxdA1RTkXZpcuQ6LOuRtGoBjTQtH2jKCN3omZCN0=";
-  };
-
-  npmDepsHash = "sha256-RZP3zWz7ZHob/QySF/6XTYOYuulGZUBQXG79fHHJfug=";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    cp card-mod.js $out
-
-    runHook postInstall
-  '';
-
-  passthru.entrypoint = "card-mod.js";
-
-  meta = {
-    description = "Add CSS styles to (almost) any lovelace card";
-    homepage = "https://github.com/thomasloven/lovelace-card-mod";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ k900 ];
-    platforms = lib.platforms.all;
-  };
-}
