From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] dsearch: rename to dux-search, 1.6.0 -> 2.0.0
Date: Wed, 21 Oct 2026 06:48:45 +0000
Message-ID: <576705.patch.8891f41b0fec@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705/commits/8891f41b0fec9f065922678332afa2e0d514eefe
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  2 +-
 nixos/modules/programs/dsearch.nix            | 53 -----------------
 nixos/modules/programs/dux-search.nix         | 57 +++++++++++++++++++
 pkgs/by-name/ds/dsearch/package.nix           | 54 ------------------
 pkgs/by-name/du/dux-search/package.nix        | 56 ++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 7 files changed, 117 insertions(+), 108 deletions(-)
 delete mode 100644 nixos/modules/programs/dsearch.nix
 create mode 100644 nixos/modules/programs/dux-search.nix
 delete mode 100644 pkgs/by-name/ds/dsearch/package.nix
 create mode 100644 pkgs/by-name/du/dux-search/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index db96cac53eee..f1ce7f3963b9 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -417,6 +417,8 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
+- Use `pkgs.dux-search` instead of `pkgs.dsearch`. Replace `programs.dsearch` with `programs.dux-search` in your configuration. Version 2.0.0 keeps compatibility aliases for the old names. The command remains `dsearch`, and the systemd user service remains `dsearch.service`.
+
 - Use `pkgs.dux-gop` instead of `pkgs.dgop`. Version 2.0.0 keeps `pkgs.dgop` as a compatibility alias. The command remains `dgop`.
 
 - Use `pkgs.dux-calendar` instead of `pkgs.dankcalendar`. Version 2.0.0 keeps `pkgs.dankcalendar` as a compatibility alias. The command remains `dcal`, and the systemd user service remains `dcal.service`.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index c8d0422ccb21..9cf1b896a79c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -209,8 +209,8 @@
   ./programs/direnv.nix
   ./programs/dmrconfig.nix
   ./programs/droidcam.nix
-  ./programs/dsearch.nix
   ./programs/dublin-traceroute.nix
+  ./programs/dux-search.nix
   ./programs/ente-auth.nix
   ./programs/environment.nix
   ./programs/envision.nix
diff --git a/nixos/modules/programs/dsearch.nix b/nixos/modules/programs/dsearch.nix
deleted file mode 100644
index 5e99478054d3..000000000000
--- a/nixos/modules/programs/dsearch.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  config,
-  lib,
-  pkgs,
-  ...
-}:
-
-let
-  inherit (lib)
-    mkEnableOption
-    mkOption
-    mkIf
-    mkPackageOption
-    types
-    ;
-
-  cfg = config.programs.dsearch;
-in
-{
-  options.programs.dsearch = {
-    enable = mkEnableOption "dsearch, a fast filesystem search service with fuzzy matching";
-
-    package = mkPackageOption pkgs "dsearch" { };
-
-    systemd = {
-      enable = mkEnableOption "systemd user service for dsearch" // {
-        default = true;
-      };
-
-      target = mkOption {
-        type = types.str;
-        default = "default.target";
-        description = ''
-          The systemd target that will automatically start the dsearch service.
-
-          By default, dsearch starts with the user session (`default.target`).
-          You can change this to `graphical-session.target` if you only want
-          it to run in graphical sessions.
-        '';
-      };
-    };
-  };
-
-  config = mkIf cfg.enable {
-    environment.systemPackages = [ cfg.package ];
-
-    systemd.packages = [ cfg.package ];
-
-    systemd.user.services.dsearch.wantedBy = mkIf cfg.systemd.enable [ cfg.systemd.target ];
-  };
-
-  meta.teams = [ lib.teams.danklinux ];
-}
diff --git a/nixos/modules/programs/dux-search.nix b/nixos/modules/programs/dux-search.nix
new file mode 100644
index 000000000000..e366d7596e68
--- /dev/null
+++ b/nixos/modules/programs/dux-search.nix
@@ -0,0 +1,57 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkIf
+    mkPackageOption
+    types
+    ;
+
+  cfg = config.programs.dux-search;
+in
+{
+  imports = [
+    (lib.mkRenamedOptionModule [ "programs" "dsearch" ] [ "programs" "dux-search" ])
+  ];
+
+  options.programs.dux-search = {
+    enable = mkEnableOption "Dux Search, a fast filesystem search service with fuzzy matching";
+
+    package = mkPackageOption pkgs "dux-search" { };
+
+    systemd = {
+      enable = mkEnableOption "systemd user service for dsearch" // {
+        default = true;
+      };
+
+      target = mkOption {
+        type = types.str;
+        default = "default.target";
+        description = ''
+          The systemd target that will automatically start the dsearch service.
+
+          By default, dsearch starts with the user session (`default.target`).
+          You can change this to `graphical-session.target` if you only want
+          it to run in graphical sessions.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+    systemd.user.services.dsearch.wantedBy = mkIf cfg.systemd.enable [ cfg.systemd.target ];
+  };
+
+  meta.teams = [ lib.teams.danklinux ];
+}
diff --git a/pkgs/by-name/ds/dsearch/package.nix b/pkgs/by-name/ds/dsearch/package.nix
deleted file mode 100644
index 163218b0512b..000000000000
--- a/pkgs/by-name/ds/dsearch/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "dsearch";
-  version = "1.6.0";
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "danksearch";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-C9mVxnPCaA6mtz8H5GwMfBjOdhLRmXrpzcDc7z99iOo=";
-  };
-
-  vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X main.Version=${finalAttrs.version}"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    install -Dm744 ./assets/dsearch.service $out/lib/systemd/user/dsearch.service
-    substituteInPlace $out/lib/systemd/user/dsearch.service \
-      --replace-fail /usr/local/bin/dsearch $out/bin/dsearch
-
-    installShellCompletion --cmd dsearch \
-      --bash <($out/bin/dsearch completion bash) \
-      --fish <($out/bin/dsearch completion fish) \
-      --zsh <($out/bin/dsearch completion zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Fast, configurable filesystem search with fuzzy matching";
-    homepage = "https://github.com/AvengeMedia/danksearch";
-    changelog = "https://github.com/AvengeMedia/danksearch/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.danklinux ];
-    mainProgram = "dsearch";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/du/dux-search/package.nix b/pkgs/by-name/du/dux-search/package.nix
new file mode 100644
index 000000000000..52d853e9242f
--- /dev/null
+++ b/pkgs/by-name/du/dux-search/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "dux-search";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-search";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GOnNob/tex//NBchfVXAjzk9Gw4K+GxyVmZBZqx0nLA=";
+  };
+
+  vendorHash = "sha256-MkRBJPsHHgH2z/hTt8Z6SM/+KNQ8PuipBALW8qbJldE=";
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X main.Version=${finalAttrs.version}"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    install -Dm744 ./assets/dsearch.service $out/lib/systemd/user/dsearch.service
+    substituteInPlace $out/lib/systemd/user/dsearch.service \
+      --replace-fail /usr/local/bin/dsearch $out/bin/dsearch
+
+    installShellCompletion --cmd dsearch \
+      --bash <($out/bin/dsearch completion bash) \
+      --fish <($out/bin/dsearch completion fish) \
+      --zsh <($out/bin/dsearch completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Fast, configurable filesystem search with fuzzy matching";
+    homepage = "https://github.com/duxlabs-dev/dux-search";
+    changelog = "https://github.com/duxlabs-dev/dux-search/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.danklinux ];
+    mainProgram = "dsearch";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e22cf4a95f85..9651ba39c445 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -760,6 +760,7 @@ mapAliases {
   dragmap = throw "'dragmap' doesn't build with latest glibc anymore and upstream repo is archived"; # Added 2026-09-03
   drone-runner-exec = throw "'drone-runner-exec' has been removed as it was deprecated and archived upstream."; # Added 2026-07-20
   dsd = throw "dsd has been removed, as it was broken and lack of upstream maintenance"; # Added 2025-08-25
+  dsearch = warnAlias "'dsearch' has been renamed to 'dux-search'" dux-search; # Added 2026-10-21
   dtv-scan-tables_linuxtv = throw "'dtv-scan-tables_linuxtv' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   dtv-scan-tables_tvheadend = throw "'dtv-scan-tables_tvheadend' has been renamed to/replaced by 'dtv-scan-tables'"; # Converted to throw 2025-10-27
   du-dust = throw "'du-dust' has been renamed to/replaced by 'dust'"; # Converted to throw 2025-10-27
