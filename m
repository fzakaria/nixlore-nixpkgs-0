From: "rnhmjoj" <rnhmjoj@inventati.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] nixos/diod: use upstream systemd unit
Date: Fri, 05 Sep 2025 01:58:16 +0000
Message-ID: <440298.patch.bc3fc179515a@nixpkgs.nixlore.dev>
In-Reply-To: <440298@nixpkgs.nixlore.dev>
References: <440298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440298/commits/bc3fc179515a5ae27e69768c16415a7a5bbc8ba8
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/network-filesystems/diod.nix     | 39 ++++++++-----------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/diod.nix b/nixos/modules/services/network-filesystems/diod.nix
index 8ad0d6e53893..efc870ee29c5 100644
--- a/nixos/modules/services/network-filesystems/diod.nix
+++ b/nixos/modules/services/network-filesystems/diod.nix
@@ -9,20 +9,6 @@ let
 
   diodBool = b: if b then "1" else "0";
 
-  diodConfig = pkgs.writeText "diod.conf" ''
-    allsquash = ${diodBool cfg.allsquash}
-    auth_required = ${diodBool cfg.authRequired}
-    exportall = ${diodBool cfg.exportall}
-    exportopts = "${lib.concatStringsSep "," cfg.exportopts}"
-    exports = { ${lib.concatStringsSep ", " (map (s: ''"${s}"'') cfg.exports)} }
-    listen = { ${lib.concatStringsSep ", " (map (s: ''"${s}"'') cfg.listen)} }
-    logdest = "${cfg.logdest}"
-    nwthreads = ${toString cfg.nwthreads}
-    squashuser = "${cfg.squashuser}"
-    statfs_passthru = ${diodBool cfg.statfsPassthru}
-    userdb = ${diodBool cfg.userdb}
-    ${cfg.extraConfig}
-  '';
 in
 {
   options = {
@@ -150,13 +136,22 @@ in
   config = lib.mkIf config.services.diod.enable {
     environment.systemPackages = [ pkgs.diod ];
 
-    systemd.services.diod = {
-      description = "diod 9P file server";
-      wantedBy = [ "multi-user.target" ];
-      after = [ "network.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.diod}/sbin/diod -f -c ${diodConfig}";
-      };
-    };
+    environment.etc."diod.conf".text = ''
+      allsquash = ${diodBool cfg.allsquash}
+      auth_required = ${diodBool cfg.authRequired}
+      exportall = ${diodBool cfg.exportall}
+      exportopts = "${lib.concatStringsSep "," cfg.exportopts}"
+      exports = { ${lib.concatStringsSep ", " (map (s: ''"${s}"'') cfg.exports)} }
+      listen = { ${lib.concatStringsSep ", " (map (s: ''"${s}"'') cfg.listen)} }
+      logdest = "${cfg.logdest}"
+      nwthreads = ${toString cfg.nwthreads}
+      squashuser = "${cfg.squashuser}"
+      statfs_passthru = ${diodBool cfg.statfsPassthru}
+      userdb = ${diodBool cfg.userdb}
+      ${cfg.extraConfig}
+    '';
+
+    systemd.packages = [ pkgs.diod ];
+    systemd.services.diod.wantedBy = [ "multi-user.target" ];
   };
 }
