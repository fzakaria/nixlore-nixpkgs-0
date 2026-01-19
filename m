From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] nixos/openvpn: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:50 +0000
Message-ID: <481641.patch.fbb27a1746b5@nixpkgs.nixlore.dev>
In-Reply-To: <481641@nixpkgs.nixlore.dev>
References: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641/commits/fbb27a1746b5cb5801b395c8921243c542557ea4
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/openvpn.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/openvpn.nix b/nixos/modules/services/networking/openvpn.nix
index cea5b180a353..0351d81d5559 100644
--- a/nixos/modules/services/networking/openvpn.nix
+++ b/nixos/modules/services/networking/openvpn.nix
@@ -83,11 +83,14 @@ let
   restartService = optionalAttrs cfg.restartAfterSleep {
     openvpn-restart = {
       wantedBy = [ "sleep.target" ];
-      script =
-        let
-          unitNames = map (n: "openvpn-${n}.service") (builtins.attrNames cfg.servers);
-        in
-        "systemctl try-restart ${lib.escapeShellArgs unitNames}";
+      serviceConfig = {
+        Type = "oneshot";
+        ExecStart =
+          let
+            unitNames = map (n: "openvpn-${n}.service") (builtins.attrNames cfg.servers);
+          in
+          "systemctl try-restart ${lib.escapeShellArgs unitNames}";
+      };
       description = "Restart system OpenVPN connections when returning from sleep";
     };
   };
