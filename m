From: "sollniss" <sollniss@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sogo: use an absolute path for sogo-tmpwatch's find
Date: Tue, 20 Oct 2026 16:01:20 +0000
Message-ID: <576461.patch.3265ed97348f@nixpkgs.nixlore.dev>
In-Reply-To: <576461@nixpkgs.nixlore.dev>
References: <576461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576461/commits/3265ed97348f8fb73d53e5f2b2229b2fac159250
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unit invoked `find` by bare name. systemd does not resolve that
against the unit's PATH, only its own compiled-in search path, so on
NixOS every hourly run failed at exec (status=203/EXEC) and the SOGo
spool was never cleaned up.

Also start the unit once in the NixOS test, so a broken ExecStart can be
detected.
---
 nixos/modules/services/web-apps/sogo.nix | 4 ++--
 nixos/tests/sogo.nix                     | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/sogo.nix b/nixos/modules/services/web-apps/sogo.nix
index e268e3ec4a3b..833236260da0 100644
--- a/nixos/modules/services/web-apps/sogo.nix
+++ b/nixos/modules/services/web-apps/sogo.nix
@@ -156,8 +156,8 @@ in
         Type = "oneshot";
 
         ExecStart = [
-          "find /var/lib/sogo/spool -type f -user sogo -atime +23 -delete"
-          "find /var/lib/sogo/spool -mindepth 1 -type d -user sogo -empty -delete"
+          "${lib.getExe' pkgs.findutils "find"} /var/lib/sogo/spool -type f -user sogo -atime +23 -delete"
+          "${lib.getExe' pkgs.findutils "find"} /var/lib/sogo/spool -mindepth 1 -type d -user sogo -empty -delete"
         ];
 
         ProtectSystem = "strict";
diff --git a/nixos/tests/sogo.nix b/nixos/tests/sogo.nix
index a531d3c617fd..9aa45cf867dd 100644
--- a/nixos/tests/sogo.nix
+++ b/nixos/tests/sogo.nix
@@ -59,5 +59,7 @@
     sogo.wait_for_open_port(20000)
     sogo.wait_for_open_port(80)
     sogo.succeed("curl -sSfL http://sogo/SOGo")
+
+    sogo.succeed("systemctl start sogo-tmpwatch.service")
   '';
 }
