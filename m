From: "Nikita Pedorich" <pedorich.n@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/n8n: add package option
Date: Fri, 12 Dec 2025 13:21:01 +0000
Message-ID: <470146.patch.eed3706aa7c7@nixpkgs.nixlore.dev>
In-Reply-To: <470146@nixpkgs.nixlore.dev>
References: <470146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470146/commits/eed3706aa7c780557974796ccc1df73200f13fd1
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/n8n.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/n8n.nix b/nixos/modules/services/misc/n8n.nix
index 60c4e1cfd3f7..e54d9c19f745 100644
--- a/nixos/modules/services/misc/n8n.nix
+++ b/nixos/modules/services/misc/n8n.nix
@@ -20,6 +20,8 @@ in
   options.services.n8n = {
     enable = lib.mkEnableOption "n8n server";
 
+    package = lib.mkPackageOption pkgs "n8n" { };
+
     openFirewall = lib.mkOption {
       type = lib.types.bool;
       default = false;
@@ -89,7 +91,7 @@ in
       };
       serviceConfig = {
         Type = "simple";
-        ExecStart = "${pkgs.n8n}/bin/n8n";
+        ExecStart = lib.getExe cfg.package;
         Restart = "on-failure";
         StateDirectory = "n8n";
 
