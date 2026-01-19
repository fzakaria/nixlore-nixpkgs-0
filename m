From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/17] nixos/invidious: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:10 +0000
Message-ID: <481640.patch.8a203cf7ff8c@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/8a203cf7ff8cb0ebdb8d4d00a2e54a2a1d14bb9a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/invidious.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 6293f69acbc3..2ff4c9d1ea8d 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -203,16 +203,15 @@ let
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
 
-      script = ''
-        mkdir -p socket
-        exec ${lib.getExe cfg.http3-ytproxy.package};
-      '';
-
       serviceConfig = {
+        ExecStart = lib.getExe cfg.http3-ytproxy.package;
         RestartSec = "2s";
         DynamicUser = true;
         User = lib.mkIf cfg.nginx.enable config.services.nginx.user;
-        RuntimeDirectory = "http3-ytproxy";
+        RuntimeDirectory = [
+          "http3-ytproxy"
+          "http3-ytproxy/socket"
+        ];
         WorkingDirectory = "/run/http3-ytproxy";
       };
     };
@@ -227,14 +226,12 @@ let
   sigHelperConfig = lib.mkIf cfg.sig-helper.enable {
     services.invidious.settings.signature_server = "tcp://${cfg.sig-helper.listenAddress}";
     systemd.services.invidious-sig-helper = {
-      script = ''
-        exec ${lib.getExe cfg.sig-helper.package} --tcp "${cfg.sig-helper.listenAddress}"
-      '';
       wantedBy = [ "multi-user.target" ];
       before = [ "invidious.service" ];
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       serviceConfig = {
+        ExecStart = "${lib.getExe cfg.sig-helper.package} --tcp '${cfg.sig-helper.listenAddress}'";
         User = "invidious-sig-helper";
         DynamicUser = true;
         Restart = "always";
