From: "Yiyu Zhou" <yiyuzhou19@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/uv: init
Date: Thu, 31 Jul 2025 10:52:49 +0000
Message-ID: <429813.patch.9ea92efe74ba@nixpkgs.nixlore.dev>
In-Reply-To: <429813@nixpkgs.nixlore.dev>
References: <429813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429813/commits/9ea92efe74ba83d204100434203b7f7bc151b123
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2511.section.md   |  2 ++
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/uv.nix                 | 22 +++++++++++++++++++
 3 files changed, 25 insertions(+)
 create mode 100644 nixos/modules/programs/uv.nix

diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index dce9eed1f083..113705ee7e7e 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -25,6 +25,8 @@
 
 - [umami](https://github.com/umami-software/umami), a simple, fast, privacy-focused alternative to Google Analytics. Available with [services.umami](#opt-services.umami.enable).
 
+- [uv](https://github.com/astral-sh/uv), Extremely fast Python package installer and resolver, written in Rust. Available as [programs.uv](#opt-programs.uv.enable).
+
 - [FileBrowser](https://filebrowser.org/), a web application for managing and sharing files. Available as [services.filebrowser](#opt-services.filebrowser.enable).
 
 - Options under [networking.getaddrinfo](#opt-networking.getaddrinfo.enable) are now allowed to declaratively configure address selection and sorting behavior of `getaddrinfo` in dual-stack networks.
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 92899fd6115f..834e123325c3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -330,6 +330,7 @@
   ./programs/turbovnc.nix
   ./programs/udevil.nix
   ./programs/usbtop.nix
+  ./programs/uv.nix
   ./programs/vim.nix
   ./programs/virt-manager.nix
   ./programs/vivid.nix
diff --git a/nixos/modules/programs/uv.nix b/nixos/modules/programs/uv.nix
new file mode 100644
index 000000000000..ac70fbac5176
--- /dev/null
+++ b/nixos/modules/programs/uv.nix
@@ -0,0 +1,22 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.uv;
+in
+{
+  options.programs.uv = {
+    enable = lib.mkEnableOption "uv";
+    package = lib.mkPackageOption pkgs "uv" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+    programs.nix-ld.enable = true;
+  };
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
