From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/nextcloud-whiteboard-server: add package option
Date: Tue, 20 Oct 2026 21:09:17 +0000
Message-ID: <576552.patch.fd17cdda4a94@nixpkgs.nixlore.dev>
In-Reply-To: <576552@nixpkgs.nixlore.dev>
References: <576552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576552/commits/fd17cdda4a9459f3d28e2eef483039b5fe75ccaf
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/nextcloud-whiteboard-server.nix        | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
index ff95f54506f5..c80946c0bb78 100644
--- a/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
+++ b/nixos/modules/services/web-apps/nextcloud-whiteboard-server.nix
@@ -11,6 +11,7 @@ let
     mkIf
     mkEnableOption
     mkOption
+    mkPackageOption
     types
     literalExpression
     ;
@@ -22,6 +23,8 @@ in
 
     enable = mkEnableOption "Nextcloud backend server for the Whiteboard app";
 
+    package = mkPackageOption pkgs "nextcloud-whiteboard-server" { };
+
     settings = mkOption {
       type = types.attrsOf types.str;
       default = { };
@@ -57,7 +60,7 @@ in
       wants = [ "network-online.target" ];
       environment = cfg.settings;
       serviceConfig = {
-        ExecStart = "${lib.getExe pkgs.nextcloud-whiteboard-server}";
+        ExecStart = lib.getExe cfg.package;
         WorkingDirectory = "%S/whiteboard";
         StateDirectory = "whiteboard";
         EnvironmentFile = [ cfg.secrets ];
