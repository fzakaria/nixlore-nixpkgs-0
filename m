From: "Prunkles" <prunkles@pawuq.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vault-agent: add instance name to RuntimeDirectory
Date: Tue, 07 Apr 2026 07:42:36 +0000
Message-ID: <507512.patch.ab9124c44952@nixpkgs.nixlore.dev>
In-Reply-To: <507512@nixpkgs.nixlore.dev>
References: <507512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507512/commits/ab9124c4495290999d49a6d284e54d745e309873
X-GitHub-Login: Prunkles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because previously different instances used the same RuntimeDirectory,
and if one instance is stopped, it will delete every other instance
RuntimeDirectory as well.
---
 nixos/modules/services/security/vault-agent.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index 81f66691eae7..98c692ca8eb5 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -52,7 +52,7 @@ let
 
                     options = {
                       pid_file = lib.mkOption {
-                        default = "/run/${flavour}/${name}.pid";
+                        default = "/run/${flavour}-${name}/pid";
                         type = types.str;
                         description = ''
                           Path to use for the pid file.
@@ -106,7 +106,7 @@ let
       serviceConfig = {
         User = instance.user;
         Group = instance.group;
-        RuntimeDirectory = flavour;
+        RuntimeDirectory = "${flavour}-${name}";
         ExecStart = "${lib.getExe instance.package} ${
           lib.optionalString (flavour == "vault-agent") "agent"
         } -config ${configFile}";
