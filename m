From: "lenny" <me@lenny.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skim: Move shell completions to package This also adds the previously missing fish completions
Date: Thu, 18 Sep 2025 17:09:17 +0000
Message-ID: <444067.patch.09c1e6c123d1@nixpkgs.nixlore.dev>
In-Reply-To: <444067@nixpkgs.nixlore.dev>
References: <444067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444067/commits/09c1e6c123d1fa292b96c811ad39648709e99792
X-GitHub-Login: LennyPenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 nixos/modules/programs/skim.nix               | 35 +++++++++----------
 pkgs/by-name/sk/skim/package.nix              |  5 +++
 3 files changed, 24 insertions(+), 18 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index adc084518d04..820e0de48f39 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -166,6 +166,8 @@
 
 - The default `kops` version is now 1.33.0 and versions 1.30 and older have been dropped. See [Upgrading Kubernetes](https://kops.sigs.k8s.io/tutorial/upgrading-kubernetes/) for instructions on how to update kOps.
 
+- `programs.skim.fuzzyCompletions` has been removed in favor of adding the completions to the package itself.
+
 - `Prosody` has been updated to major release 13 which removed some obsoleted modules and brought a couple of major and breaking changes:
   - The `http_files` module is now disabled by default because it now requires `http_files_dir` to be configured.
   - The `vcard_muc` module has been removed and got replaced by the inbuilt `muc_vcard` module.
diff --git a/nixos/modules/programs/skim.nix b/nixos/modules/programs/skim.nix
index 67d7396d0344..97ec4bd0ecba 100644
--- a/nixos/modules/programs/skim.nix
+++ b/nixos/modules/programs/skim.nix
@@ -8,38 +8,37 @@ let
   inherit (lib)
     mkEnableOption
     mkPackageOption
-    optional
+    mkRemovedOptionModule
     optionalString
+    mkIf
     ;
   cfg = config.programs.skim;
 in
 {
+  imports = [
+    (mkRemovedOptionModule [ "programs" "skim" "fuzzyCompletion" ]
+      "programs.skim.fuzzyCompletion has been removed. Completions are now included in the package itself."
+    )
+  ];
+
   options = {
     programs.skim = {
-      fuzzyCompletion = mkEnableOption "fuzzy completion with skim";
+      enable = mkEnableOption "skim fuzzy finder";
       keybindings = mkEnableOption "skim keybindings";
       package = mkPackageOption pkgs "skim" { };
     };
   };
 
-  config = {
-    environment.systemPackages = optional (cfg.keybindings || cfg.fuzzyCompletion) cfg.package;
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
 
-    programs.bash.interactiveShellInit =
-      optionalString cfg.fuzzyCompletion ''
-        source ${cfg.package}/share/skim/completion.bash
-      ''
-      + optionalString cfg.keybindings ''
-        source ${cfg.package}/share/skim/key-bindings.bash
-      '';
+    programs.bash.interactiveShellInit = optionalString cfg.keybindings ''
+      source ${cfg.package}/share/skim/key-bindings.bash
+    '';
 
-    programs.zsh.interactiveShellInit =
-      optionalString cfg.fuzzyCompletion ''
-        source ${cfg.package}/share/skim/completion.zsh
-      ''
-      + optionalString cfg.keybindings ''
-        source ${cfg.package}/share/skim/key-bindings.zsh
-      '';
+    programs.zsh.interactiveShellInit = optionalString cfg.keybindings ''
+      source ${cfg.package}/share/skim/key-bindings.zsh
+    '';
 
     programs.fish.interactiveShellInit = optionalString cfg.keybindings ''
       source ${cfg.package}/share/skim/key-bindings.fish && skim_key_bindings
diff --git a/pkgs/by-name/sk/skim/package.nix b/pkgs/by-name/sk/skim/package.nix
index c9c447cc9c92..fda052e974da 100644
--- a/pkgs/by-name/sk/skim/package.nix
+++ b/pkgs/by-name/sk/skim/package.nix
@@ -51,6 +51,11 @@ rustPlatform.buildRustPackage rec {
 
     installBin sk-share
     installManPage $(find man -type f)
+    installShellCompletion \
+      --cmd sk \
+      --bash shell/completion.bash \
+      --fish shell/completion.fish \
+      --zsh shell/completion.zsh
   '';
 
   # Doc tests are broken on aarch64
