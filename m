From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_nixos/treewide:_don=E2=80=99t_redundantly_disable_`?= =?utf-8?q?boot.enableContainers`?=
Date: Mon, 25 Aug 2025 19:22:44 +0000
Message-ID: <436855.patch.67eb21483d59@nixpkgs.nixlore.dev>
In-Reply-To: <436855@nixpkgs.nixlore.dev>
References: <436855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436855/commits/67eb21483d59f63f7f1884926af124684e72f078
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/minimal.nix      | 3 ---
 nixos/modules/profiles/perlless.nix     | 1 -
 nixos/tests/disable-installer-tools.nix | 1 -
 3 files changed, 5 deletions(-)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index ddeca9601e66..e013418c386c 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -30,9 +30,6 @@ in
     fish.generateCompletions = mkDefault false;
   };
 
-  # This pulls in nixos-containers which depends on Perl.
-  boot.enableContainers = mkDefault false;
-
   services = {
     logrotate.enable = mkDefault false;
     udisks2.enable = mkDefault false;
diff --git a/nixos/modules/profiles/perlless.nix b/nixos/modules/profiles/perlless.nix
index 73758a7bed9e..8df815a92443 100644
--- a/nixos/modules/profiles/perlless.nix
+++ b/nixos/modules/profiles/perlless.nix
@@ -11,7 +11,6 @@
   system.tools.nixos-generate-config.enable = lib.mkDefault false;
   programs.less.lessopen = lib.mkDefault null;
   programs.command-not-found.enable = lib.mkDefault false;
-  boot.enableContainers = lib.mkDefault false;
   boot.loader.grub.enable = lib.mkDefault false;
   environment.defaultPackages = lib.mkDefault [ ];
   documentation.info.enable = lib.mkDefault false;
diff --git a/nixos/tests/disable-installer-tools.nix b/nixos/tests/disable-installer-tools.nix
index ac8fa4cbf46a..902b9f0ff505 100644
--- a/nixos/tests/disable-installer-tools.nix
+++ b/nixos/tests/disable-installer-tools.nix
@@ -11,7 +11,6 @@
     { pkgs, lib, ... }:
     {
       system.disableInstallerTools = true;
-      boot.enableContainers = false;
       environment.defaultPackages = [ ];
     };
 
