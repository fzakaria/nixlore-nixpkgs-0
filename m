From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] nixos/sshguard: fix journalctl flag
Date: Sat, 18 Oct 2025 17:39:52 +0000
Message-ID: <453278.patch.a8693cefa265@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/a8693cefa2656ed85e1b29a5d6922288441fdf56
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The option description for `services.sshguard.services` claims that the
listed values are the services whose logs should be provided to
sshguard. However, the flag used with these values when provided to
journalctl means that they were considered the syslog identifiers.

Due to this issue, monitoring the sshd unit would not work by default.
---
 nixos/modules/services/security/sshguard.nix | 26 +++++++++++---------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 218304c32c78..30a49b429f8c 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -83,7 +83,9 @@ in
         ];
         type = lib.types.listOf lib.types.str;
         description = ''
-          Systemd services sshguard should receive logs of.
+          Systemd services or syslog identifiers sshguard should receive logs of.
+
+          See also <https://github.com/SSHGuard/sshguard/blob/master/src/common/attack.h> for a list of known services.
         '';
       };
 
@@ -131,17 +133,17 @@ in
         StandardError = "journal";
         SyslogIdentifier = "sshguard-logger";
 
-        ExecStart = let
-          args = lib.concatStringsSep " " (
-            [
-              "-afb"
-              "-p info"
-              "-o cat"
-              "-n1"
-            ]
-            ++ (map (name: "-t ${lib.escapeShellArg name}") cfg.services)
-          );
-        in
+        ExecStart =
+          let
+            args = lib.cli.toGNUCommandLineShell { } {
+              all = true;
+              follow = true;
+              priority = "info";
+              output = "cat";
+              lines = 1;
+              unit = cfg.services;
+            };
+          in
           if cfg.enableInspectableLogStream then
             pkgs.writeShellScript "sshguard-logger-start" "${config.systemd.package}/bin/journalctl ${args} |& ${lib.getExe' pkgs.coreutils "tee"} >(cat 1>&2)"
           else
