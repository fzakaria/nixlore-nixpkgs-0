From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] shisho: drop
Date: Tue, 28 Apr 2026 13:02:10 +0000
Message-ID: <514414.patch.d00e5c41bfa7@nixpkgs.nixlore.dev>
In-Reply-To: <514414@nixpkgs.nixlore.dev>
References: <514414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514414/commits/d00e5c41bfa77e877b70a0954f26ad22080ef673
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2605.section.md |  2 +
 pkgs/by-name/sh/shisho/package.nix   | 63 ----------------------------
 pkgs/top-level/aliases.nix           |  1 +
 3 files changed, 3 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shisho/package.nix

diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index 9ce8921e827d..55eb84685c12 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -262,6 +262,8 @@
 
 - `opensmtpd-filter-dkimsign` is now installed into `libexec/smtpd` instead of `libexec/opensmtpd` so that now it is properly linked into the environment built by `services.opensmtpd.procPackages`. If you hardcoded path to `filter-dkimsign` please consider using this option.
 
+- `shisho` has been removed because it's archived. `semgrep`, `opengrep`, and `ast-grep` provide similar functionality.
+
 - `services.openssh.settings.AcceptEnv` now explicitly defined as an option that takes a list of strings, to facilitate option merging. Setting it to a string value is no longer supported.
 
 - All Xfce packages have been moved to top level (e.g. if you previously added `pkgs.xfce.xfce4-whiskermenu-plugin` to `environment.systemPackages`, you will need to change it to `pkgs.xfce4-whiskermenu-plugin`). The `xfce` scope will be removed in NixOS 26.11.
diff --git a/pkgs/by-name/sh/shisho/package.nix b/pkgs/by-name/sh/shisho/package.nix
deleted file mode 100644
index 80a54a90f3d1..000000000000
--- a/pkgs/by-name/sh/shisho/package.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
-  rustfmt,
-  stdenv,
-}:
-
-rustPlatform.buildRustPackage (finalAttrs: {
-  pname = "shisho";
-  version = "0.5.2";
-
-  src = fetchFromGitHub {
-    owner = "flatt-security";
-    repo = "shisho";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-G7sHaDq+F5lXNaF1sSLUecdjZbCejJE79P4AQifKdFY=";
-    fetchSubmodules = true;
-  };
-
-  cargoHash = "sha256-gv3qvDzqwuuAVpbaOpMI7DuapSALMr/qzyhor3avYQI=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    # required to build serde-sarif dependency
-    rustfmt
-  ];
-
-  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd shisho \
-      --bash <($out/bin/shisho completion bash) \
-      --fish <($out/bin/shisho completion fish) \
-      --zsh <($out/bin/shisho completion zsh)
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    $out/bin/shisho --help
-    $out/bin/shisho --version | grep "${finalAttrs.version}"
-
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    homepage = "https://docs.shisho.dev/shisho/";
-    changelog = "https://docs.shisho.dev/changelog/";
-    description = "Lightweight static analyzer for several programming languages";
-    mainProgram = "shisho";
-    longDescription = ''
-      Shisho is a lightweight static code analyzer designed for developers and
-      is the core engine for Shisho products. It is, so to speak, like a
-      pluggable and configurable linter; it gives developers a way to codify
-      your domain knowledge over your code as rules. With powerful automation
-      and integration capabilities, the rules will help you find and fix issues
-      semiautomatically.
-    '';
-    license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ jk ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 11c1707ba984..c05e977419a3 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1855,6 +1855,7 @@ mapAliases {
   shades-of-gray-theme = throw "'shades-of-gray-theme' has been removed because upstream is a 404"; # Added 2025-12-20
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
+  shisho = throw "'shisho' has been removed, as it is archived upstream. Consider using 'semgrep', 'opengrep', or 'ast-grep' instead"; # Added 2026-04-28
   sic-image-cli = warnAlias "'sic-image-cli' has been renamed to 'imagineer'" imagineer; # Added 2026-03-29
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
   sierra-breeze-enhanced = throw "'sierra-breeze-enhanced' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
