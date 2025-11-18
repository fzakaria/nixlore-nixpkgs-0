From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/docuum: add package option
Date: Tue, 18 Nov 2025 17:22:39 +0000
Message-ID: <462945.patch.87dcffd79d09@nixpkgs.nixlore.dev>
In-Reply-To: <462945@nixpkgs.nixlore.dev>
References: <462945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462945/commits/87dcffd79d09c20666cf86fb026c1e6c88b44595
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/docuum.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/admin/docuum.nix b/nixos/modules/services/admin/docuum.nix
index a2516cf9eb94..68c8e78f0c4c 100644
--- a/nixos/modules/services/admin/docuum.nix
+++ b/nixos/modules/services/admin/docuum.nix
@@ -11,6 +11,7 @@ let
   inherit (lib)
     mkIf
     mkEnableOption
+    mkPackageOption
     mkOption
     getExe
     types
@@ -22,6 +23,8 @@ in
   options.services.docuum = {
     enable = mkEnableOption "docuum daemon";
 
+    package = mkPackageOption pkgs "docuum" { };
+
     threshold = mkOption {
       description = "Threshold for deletion in bytes, like `10 GB`, `10 GiB`, `10GB` or percentage-based thresholds like `50%`";
       type = types.str;
@@ -72,7 +75,7 @@ in
         SupplementaryGroups = [ "docker" ];
         ExecStart = utils.escapeSystemdExecArgs (
           [
-            (getExe pkgs.docuum)
+            (getExe cfg.package)
             "--threshold"
             cfg.threshold
             "--deletion-chunk-size"
