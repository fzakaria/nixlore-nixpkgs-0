From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/kde-pim: enable all the user facing bits by default
Date: Thu, 08 Oct 2026 08:32:37 +0000
Message-ID: <571651.patch.9c6cb8b39653@nixpkgs.nixlore.dev>
In-Reply-To: <571651@nixpkgs.nixlore.dev>
References: <571651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571651/commits/9c6cb8b3965343a92ed4852a233ed6757456506f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/kde-pim.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/kde-pim.nix b/nixos/modules/programs/kde-pim.nix
index 4699baac96ac..c7425b138aa1 100644
--- a/nixos/modules/programs/kde-pim.nix
+++ b/nixos/modules/programs/kde-pim.nix
@@ -7,13 +7,20 @@
 
 let
   cfg = config.programs.kde-pim;
+  mkProgramOption =
+    name:
+    lib.mkEnableOption name
+    // {
+      default = cfg.enable;
+      defaultText = "config.programs.kde-pim.enable";
+    };
 in
 {
   options.programs.kde-pim = {
     enable = lib.mkEnableOption "KDE PIM base packages";
-    kmail = lib.mkEnableOption "KMail";
-    kontact = lib.mkEnableOption "Kontact";
-    merkuro = lib.mkEnableOption "Merkuro";
+    kmail = mkProgramOption "KMail";
+    kontact = mkProgramOption "Kontact";
+    merkuro = mkProgramOption "Merkuro";
   };
 
   config = lib.mkIf cfg.enable {
