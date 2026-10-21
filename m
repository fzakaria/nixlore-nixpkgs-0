From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] dgop: rename to dux-gop, 1.6.2 -> 2.0.0
Date: Wed, 21 Oct 2026 06:48:44 +0000
Message-ID: <576705.patch.3933387f474c@nixpkgs.nixlore.dev>
In-Reply-To: <576705@nixpkgs.nixlore.dev>
References: <576705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576705/commits/3933387f474cd974118aca07c89560389b026765
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 pkgs/by-name/dg/dgop/package.nix              | 50 ------------------
 pkgs/by-name/du/dux-gop/package.nix           | 52 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 55 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/by-name/dg/dgop/package.nix
 create mode 100644 pkgs/by-name/du/dux-gop/package.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 0edd3fc5c5e8..db96cac53eee 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -417,6 +417,8 @@
 
 - The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
 
+- Use `pkgs.dux-gop` instead of `pkgs.dgop`. Version 2.0.0 keeps `pkgs.dgop` as a compatibility alias. The command remains `dgop`.
+
 - Use `pkgs.dux-calendar` instead of `pkgs.dankcalendar`. Version 2.0.0 keeps `pkgs.dankcalendar` as a compatibility alias. The command remains `dcal`, and the systemd user service remains `dcal.service`.
 
 - Use `pkgs.dux-greeter` instead of `pkgs.dms-greeter`. Replace `services.displayManager.dms-greeter` with `services.displayManager.dux-greeter` in your configuration. Version 2.0.0 keeps compatibility aliases for the old names. The command remains `dms-greeter`. The greeter retains its `dms-greeter` system user and `/var/lib/dms-greeter` data directory.
diff --git a/pkgs/by-name/dg/dgop/package.nix b/pkgs/by-name/dg/dgop/package.nix
deleted file mode 100644
index 7a9c6e5f5fd0..000000000000
--- a/pkgs/by-name/dg/dgop/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nix-update-script,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "dgop";
-  version = "1.6.2";
-
-  src = fetchFromGitHub {
-    owner = "AvengeMedia";
-    repo = "dgop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0zWMFcxLZEVPzCRe5yDgPlPHBNgw3MMq78MAUvGNu/4=";
-  };
-
-  vendorHash = "sha256-agVGh6togqHNCU7/3xDnmfF6bNlm2TAnXw5JhhUivgs=";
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
-    installShellCompletion --cmd dgop \
-      --bash <($out/bin/dgop completion bash) \
-      --fish <($out/bin/dgop completion fish) \
-      --zsh <($out/bin/dgop completion zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "API & CLI for System & Process Monitoring";
-    homepage = "https://github.com/AvengeMedia/dgop";
-    changelog = "https://github.com/AvengeMedia/dgop/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
-    teams = [ lib.teams.danklinux ];
-    mainProgram = "dgop";
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/du/dux-gop/package.nix b/pkgs/by-name/du/dux-gop/package.nix
new file mode 100644
index 000000000000..124639fbb756
--- /dev/null
+++ b/pkgs/by-name/du/dux-gop/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildGo127Module,
+  fetchFromGitHub,
+  installShellFiles,
+  nix-update-script,
+}:
+
+buildGo127Module (finalAttrs: {
+  pname = "dux-gop";
+  version = "2.0.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "duxlabs-dev";
+    repo = "dux-gop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GTDomQTBU132DVjqX/o3cZBo9ylUWLvUJ74PSlahgTo=";
+  };
+
+  vendorHash = "sha256-bVrNwxylrKkmDWdrw+G/yi3DgVdRZtOVn53HfmpXjJk=";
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
+    installShellCompletion --cmd dgop \
+      --bash <($out/bin/dgop completion bash) \
+      --fish <($out/bin/dgop completion fish) \
+      --zsh <($out/bin/dgop completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "API & CLI for System & Process Monitoring";
+    homepage = "https://github.com/duxlabs-dev/dux-gop";
+    changelog = "https://github.com/duxlabs-dev/dux-gop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.danklinux ];
+    mainProgram = "dgop";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3415c059db82..e22cf4a95f85 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -722,6 +722,7 @@ mapAliases {
   devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
   devmem2 = throw "'devmem2' has been removed due to being broken and lack of maintenance. Consider using the devmem command from 'busybox' or 'toybox'."; # Added 2026-07-24
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
+  dgop = warnAlias "'dgop' has been renamed to 'dux-gop'" dux-gop; # Added 2026-10-21
   diopser = throw "'diopser' has been removed because upstream archived the project in May 2022. Use 'nih-plug' instead."; # Added 2026-09-02
   discord-screenaudio = throw "discord-screenaudio has been removed because it was archived upstream. Use vesktop instead."; # added 2025-11-29
   disk-inventory-x = throw "disk-inventory-x has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
