From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] nixos/config-file-option: allow null, add defaultText
Date: Tue, 23 Jun 2026 16:13:07 +0000
Message-ID: <534637.patch.13ee994642ea@nixpkgs.nixlore.dev>
In-Reply-To: <534637@nixpkgs.nixlore.dev>
References: <534637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534637/commits/13ee994642eae808c879f44a428f86986f1aff90
X-GitHub-Login: DazWorrall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/image/config-file-option.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/image/config-file-option.nix b/nixos/modules/image/config-file-option.nix
index 033987f93b2b..2e96f47b09ce 100644
--- a/nixos/modules/image/config-file-option.nix
+++ b/nixos/modules/image/config-file-option.nix
@@ -2,11 +2,15 @@
 
 {
   options.virtualisation.configFile = lib.mkOption {
-    type = lib.types.path;
+    type = lib.types.nullOr lib.types.path;
+    default = null;
+    defaultText = lib.literalMD "a default configuration file supplied by the respective image builder";
     description = ''
       A path to a NixOS configuration file which will be placed at
       `/etc/nixos/configuration.nix` in generated virtual machine images and
       used when switching to a new configuration.
+      Image builders set a builder-specific default; if set to `null` and no
+      builder default applies, no configuration file is installed.
     '';
   };
 }
