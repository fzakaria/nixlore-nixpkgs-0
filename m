From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] television: install generated completion instead
Date: Sun, 14 Dec 2025 03:00:55 +0000
Message-ID: <470595.patch.02ff23113ad9@nixpkgs.nixlore.dev>
In-Reply-To: <470595@nixpkgs.nixlore.dev>
References: <470595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470595/commits/02ff23113ad96329fab23a3deef266c225d9a7f1
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/television/package.nix | 35 ++++++++------------------
 1 file changed, 10 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
index d42137fa558d..f6ec6930f2bf 100644
--- a/pkgs/by-name/te/television/package.nix
+++ b/pkgs/by-name/te/television/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   callPackage,
   installShellFiles,
+  writableTmpDirAsHomeHook,
   nix-update-script,
   testers,
   targetPackages,
@@ -33,41 +34,25 @@ let
     strictDeps = true;
     nativeBuildInputs = [
       installShellFiles
+      writableTmpDirAsHomeHook
     ];
 
     # TODO(@getchoo): Investigate selectively disabling some tests, or fixing them
     # https://github.com/NixOS/nixpkgs/pull/423662#issuecomment-3156362941
     doCheck = false;
 
-    postPatch = ''
-      # Remove keybinding overrides from shell completion scripts
-      # Users should configure their own keybindings
-
-      # Bash: Remove bind commands
-      sed -i '/^# Bind the functions to key combinations/,$d' \
-        television/utils/shell/completion.bash
-
-      # Fish: Remove bind commands for both modes
-      sed -i '/^for mode in default insert/,$d' \
-        television/utils/shell/completion.fish
-
-      # Nushell: Remove keybinding configuration
-      sed -i '/^# Bind custom keybindings/,$d' \
-        television/utils/shell/completion.nu
-
-      # Zsh: Remove zle and bindkey commands
-      sed -i '/^zle -N tv-smart-autocomplete/,$d' \
-        television/utils/shell/completion.zsh
-    '';
-
     postInstall = ''
       installManPage target/${stdenv.hostPlatform.rust.cargoShortTarget}/assets/tv.1
 
+      # These are actually shell integrations with keybindings
+      install -Dm644 television/utils/shell/completion.* -t $out/share/television/
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
       installShellCompletion --cmd tv \
-        television/utils/shell/completion.bash \
-        television/utils/shell/completion.fish \
-        television/utils/shell/completion.nu \
-        television/utils/shell/completion.zsh
+        --bash <($out/bin/tv init bash) \
+        --fish <($out/bin/tv init fish) \
+        --zsh <($out/bin/tv init zsh) \
+        --nushell <($out/bin/tv init nu)
     '';
 
     passthru = {
