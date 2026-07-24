From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dms-greeter: init at 1.6.0
Date: Fri, 24 Jul 2026 12:49:26 +0000
Message-ID: <545231.patch.bef1d9e91834@nixpkgs.nixlore.dev>
In-Reply-To: <545231@nixpkgs.nixlore.dev>
References: <545231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545231/commits/bef1d9e91834601332de0af090d7ce3dcf60738d
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/display-managers/dms-greeter.nix | 22 +------
 pkgs/by-name/dm/dms-greeter/package.nix       | 64 +++++++++++++++++++
 2 files changed, 67 insertions(+), 19 deletions(-)
 create mode 100644 pkgs/by-name/dm/dms-greeter/package.nix

diff --git a/nixos/modules/services/display-managers/dms-greeter.nix b/nixos/modules/services/display-managers/dms-greeter.nix
index cb6a4126ff9c..53996b3f064f 100644
--- a/nixos/modules/services/display-managers/dms-greeter.nix
+++ b/nixos/modules/services/display-managers/dms-greeter.nix
@@ -44,19 +44,17 @@ let
       makeBinPath [
         cfg.quickshell.package
         compositorPkg
+        pkgs.glib # provides gdbus, used by the fprintd hardware probe and portal reads
       ]
     }
     ${
       escapeShellArgs (
         [
-          "sh"
-          "${cfg.package}/share/quickshell/dms/Modules/Greetd/assets/dms-greeter"
+          "${cfg.package}/bin/dms-greeter"
           "--cache-dir"
           cacheDir
           "--command"
           cfg.compositor.name
-          "-p"
-          "${cfg.package}/share/quickshell/dms"
         ]
         ++ lib.optionals (cfg.compositor.customConfig != "") [
           "-C"
@@ -114,21 +112,7 @@ in
   options.services.displayManager.dms-greeter = {
     enable = mkEnableOption "DankMaterialShell greeter";
 
-    package = mkOption {
-      type = types.package;
-      default = if cfgDms.enable then cfgDms.package else pkgs.dms-shell;
-      defaultText = literalExpression ''
-        if config.programs.dms-shell.enable
-        then config.programs.dms-shell.package
-        else pkgs.dms-shell;
-      '';
-      description = ''
-        The DankMaterialShell package to use for the greeter.
-
-        Defaults to the package from `programs.dms-shell` if it is enabled,
-        otherwise defaults to `pkgs.dms-shell`.
-      '';
-    };
+    package = lib.mkPackageOption pkgs "dms-greeter" { };
 
     compositor = {
       name = mkOption {
diff --git a/pkgs/by-name/dm/dms-greeter/package.nix b/pkgs/by-name/dm/dms-greeter/package.nix
new file mode 100644
index 000000000000..a4e0b917e843
--- /dev/null
+++ b/pkgs/by-name/dm/dms-greeter/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenvNoCC,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "dms-greeter";
+  version = "1.6.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "AvengeMedia";
+    repo = "dank-greeter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-XAd81SHwl7zChwpl+PXjePzV9bejy9e2WataOZJ+ioA=";
+    fetchSubmodules = true;
+  };
+
+  vendorHash = "sha256-Ort6y6BTKfuMRjDpTjY5tnCE5VAS4CItwo1U5dAvHpw=";
+
+  modRoot = "core";
+  subPackages = [ "cmd/dms-greeter" ];
+
+  tags = [ "withshell" ];
+
+  # Bakes the quickshell UI into the binary
+  preBuild = ''
+    make sync-shell
+  '';
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [
+    installShellFiles
+  ];
+
+  postInstall = lib.optionalString (stdenvNoCC.buildPlatform.canExecute stdenvNoCC.hostPlatform) ''
+    installShellCompletion --cmd dms-greeter \
+      --bash <($out/bin/dms-greeter completion bash) \
+      --fish <($out/bin/dms-greeter completion fish) \
+      --zsh <($out/bin/dms-greeter completion zsh)
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Greetd-based greeter for the Dank Material Linux suite";
+    homepage = "https://github.com/AvengeMedia/dank-greeter";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ johnrtitor ];
+    teams = [ lib.teams.danklinux ];
+    mainProgram = "dms-greeter";
+  };
+})
