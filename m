From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mighttpd2: add package option
Date: Thu, 02 Apr 2026 19:03:35 +0000
Message-ID: <506091.patch.336bd3a77c36@nixpkgs.nixlore.dev>
In-Reply-To: <506091@nixpkgs.nixlore.dev>
References: <506091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506091/commits/336bd3a77c36b1daa1dfa7e0ffdb15ec17f0fc3d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/mighttpd2.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/mighttpd2.nix b/nixos/modules/services/web-servers/mighttpd2.nix
index 09f5f847f74a..90cd42dc23f7 100644
--- a/nixos/modules/services/web-servers/mighttpd2.nix
+++ b/nixos/modules/services/web-servers/mighttpd2.nix
@@ -16,6 +16,8 @@ in
   options.services.mighttpd2 = {
     enable = mkEnableOption "Mighttpd2 web server";
 
+    package = mkPackageOption pkgs [ "haskellPackages" "mighttpd2" ] { };
+
     config = mkOption {
       default = "";
       example = ''
@@ -113,7 +115,7 @@ in
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         ExecStart = ''
-          ${pkgs.haskellPackages.mighttpd2}/bin/mighty \
+          ${lib.getExe' cfg.package "mighty"} \
             ${configFile} \
             ${routingFile} \
             +RTS -N${optionalString (cfg.cores != null) "${cfg.cores}"}
