From: "Proteus Qian" <sudaku233@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/bind: use snake case for var install_scripts
Date: Thu, 21 May 2026 18:05:43 +0000
Message-ID: <522745.patch.fea7d08f7a51@nixpkgs.nixlore.dev>
In-Reply-To: <522745@nixpkgs.nixlore.dev>
References: <522745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522745/commits/fea7d08f7a510cef0de528befcb615462e5251c5
X-GitHub-Login: magic0whi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Proteus Qian <sudaku233@outlook.com>
---
 nixos/modules/services/networking/bind.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/bind.nix b/nixos/modules/services/networking/bind.nix
index 79fbd109ac1e..0140353bf3b5 100644
--- a/nixos/modules/services/networking/bind.nix
+++ b/nixos/modules/services/networking/bind.nix
@@ -922,8 +922,8 @@ in
         let
           # Filter out only the mutable domains
           mutable_domains = lib.filterAttrs (_: pcsd_domain: pcsd_domain.mutable) processed_domains;
-          # Generate the install commands for all files (main + reverse) for each mutable domain
-          installScripts = lib.mapAttrsToList (
+          # Generate the install commands for each mutable domain
+          install_scripts = lib.mapAttrsToList (
             _: pcsd_domain:
             lib.concatMapStringsSep "\n" (
               file: "install -m 0644 ${file} ${config.services.bind.directory}/${file.name}"
@@ -935,7 +935,7 @@ in
             ${lib.getExe' bindPkg "rndc-confgen"} -c ${bindRndcKeyFile} -a -A ${bindRndcMacType} 2>/dev/null
           fi
         ''
-        + (lib.optionalString (mutable_domains != { }) (lib.concatLines installScripts));
+        + (lib.optionalString (mutable_domains != { }) (lib.concatLines install_scripts));
 
       serviceConfig = {
         Type = "forking"; # Set type to forking, see https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=900788
