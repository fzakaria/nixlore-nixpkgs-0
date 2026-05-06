From: "Tomas Drtina" <tdrtina-ext@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/38] nixos/terraform-cloud-agent: fix args rendering
Date: Wed, 06 May 2026 22:22:48 +0000
Message-ID: <517462.patch.f6e090c0bbd2@nixpkgs.nixlore.dev>
In-Reply-To: <517462@nixpkgs.nixlore.dev>
References: <517462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517462/commits/f6e090c0bbd26390250fa3e4285534fd32c53da4
X-GitHub-Login: riz0id
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/infrastructure/terraform-cloud-agent/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix b/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix
index c2c329e2828d..e4fd47eadf4a 100644
--- a/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix
+++ b/nixos/modules/services/infrastructure/terraform-cloud-agent/default.nix
@@ -3,6 +3,8 @@ let
   cfg = config.services.terraform-cloud-agent;
 
   packageWithMain = lib.types.addCheck lib.types.package (x: x ? meta.mainProgram);
+
+  renderArgs = args: lib.cli.toCommandLineShell (k: { option = "-${k}"; explicitBool = false; sep = "="; }) args;
 in
 {
   options.services.terraform-cloud-agent = {
@@ -134,7 +136,7 @@ in
         export TFC_AGENT_DATA_DIR=$STATE_DIRECTORY
         export TFC_AGENT_CACHE_DIR=$CACHE_DIRECTORY
     
-        ${lib.getExe pkgs.terraform-cloud-agent} ${lib.cli.toGNUCommandLineShell { mkOptionName = k: "-${k}"; } cfg.flags}
+        ${lib.getExe pkgs.terraform-cloud-agent} ${renderArgs cfg.flags}
       '';
 
       serviceConfig = {
