From: "Simon" <175155691+Simon-Weij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] macfanctld: init at f958bb1860f598ba92f9dc2880cad8892124099e
Date: Sat, 17 Oct 2026 16:53:16 +0000
Message-ID: <575329.patch.df6f857b24b5@nixpkgs.nixlore.dev>
In-Reply-To: <575329@nixpkgs.nixlore.dev>
References: <575329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575329/commits/df6f857b24b5e5251c99de0d877ee43b69a4d000
X-GitHub-Login: inomish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/services/hardware/macfanctld.nix  | 27 ++++++++++++
 pkgs/by-name/ma/macfanctld/package.nix        | 44 +++++++++++++++++++
 3 files changed, 72 insertions(+)
 create mode 100644 nixos/modules/services/hardware/macfanctld.nix
 create mode 100644 pkgs/by-name/ma/macfanctld/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index aa64e6e20686..9fd215c439da 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -717,6 +717,7 @@
   ./services/hardware/libinput.nix
   ./services/hardware/lirc.nix
   ./services/hardware/logiops.nix
+  ./services/hardware/macfanctld.nix
   ./services/hardware/monado.nix
   ./services/hardware/nvidia-container-toolkit
   ./services/hardware/nvidia-optimus.nix
diff --git a/nixos/modules/services/hardware/macfanctld.nix b/nixos/modules/services/hardware/macfanctld.nix
new file mode 100644
index 000000000000..e816ca6c57cc
--- /dev/null
+++ b/nixos/modules/services/hardware/macfanctld.nix
@@ -0,0 +1,27 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.macfanctld;
+in
+{
+  options.services.macfanctld = {
+    enable = lib.mkEnableOption "Fan control for MacBook";
+    package = lib.mkPackageOption pkgs "macfanctld" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.macfanctld = {
+      description = "Fan control for Macbook";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.package} -f";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/ma/macfanctld/package.nix b/pkgs/by-name/ma/macfanctld/package.nix
new file mode 100644
index 000000000000..0bffc52ef9ed
--- /dev/null
+++ b/pkgs/by-name/ma/macfanctld/package.nix
@@ -0,0 +1,44 @@
+{
+  stdenv,
+  fetchFromGitHub,
+  lib,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "macfanctld";
+  version = "f958bb1860f598ba92f9dc2880cad8892124099e";
+
+  src = fetchFromGitHub {
+    owner = "MikaelStrom";
+    repo = "${finalAttrs.pname}";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-O7ozlpO7uJaDPwl9FX3mB773HNnOguNeoVVZmlVRgWE=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  buildPhase = ''
+    runHook preBuild
+
+    make
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 macfanctld $out/bin/macfanctld
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/MikaelStrom/macfanctld";
+    description = "Fan control for MacBook";
+    maintainers = with lib.maintainers; [ inomish ];
+    license = lib.licenses.unfree;
+    platforms = lib.platforms.linux;
+    mainProgram = "macfanctld";
+  };
+})
