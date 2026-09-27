From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/telegraf: add package maintainers
Date: Sun, 27 Sep 2026 02:13:34 +0000
Message-ID: <567315.patch.f616b05bbedb@nixpkgs.nixlore.dev>
In-Reply-To: <567315@nixpkgs.nixlore.dev>
References: <567315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567315/commits/f616b05bbedb2cbf40ebb5a462770aae8733807f
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current test maintainer also maintains the package
---
 nixos/modules/services/monitoring/telegraf.nix | 4 ++++
 nixos/tests/telegraf.nix                       | 4 ++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/telegraf.nix b/nixos/modules/services/monitoring/telegraf.nix
index bcdd2ece5718..8ad6830f2a60 100644
--- a/nixos/modules/services/monitoring/telegraf.nix
+++ b/nixos/modules/services/monitoring/telegraf.nix
@@ -11,6 +11,10 @@ let
   configFile = settingsFormat.generate "config.toml" cfg.extraConfig;
 in
 {
+  meta = {
+    inherit (pkgs.telegraf.meta) maintainers;
+  };
+
   ###### interface
   options = {
     services.telegraf = {
diff --git a/nixos/tests/telegraf.nix b/nixos/tests/telegraf.nix
index 68abd2f5f158..36bee01c98e3 100644
--- a/nixos/tests/telegraf.nix
+++ b/nixos/tests/telegraf.nix
@@ -1,8 +1,8 @@
 { pkgs, ... }:
 {
   name = "telegraf";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ mic92 ];
+  meta = {
+    inherit (pkgs.telegraf.meta) maintainers;
   };
 
   containers.machine =
