From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/znc: wrap ExecStart, use getExe'
Date: Tue, 28 Apr 2020 16:37:59 +0000
Message-ID: <86226.patch.30b79a270be1@nixpkgs.nixlore.dev>
In-Reply-To: <86226@nixpkgs.nixlore.dev>
References: <86226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86226/commits/30b79a270be1624764dfbd17eea8a82e62cc1f0b
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/znc/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/znc/default.nix b/nixos/modules/services/networking/znc/default.nix
index 47899f8753ff..614814992c73 100644
--- a/nixos/modules/services/networking/znc/default.nix
+++ b/nixos/modules/services/networking/znc/default.nix
@@ -286,7 +286,12 @@ in
         User = cfg.user;
         Group = cfg.group;
         Restart = "always";
-        ExecStart = "${pkgs.znc}/bin/znc --foreground --datadir ${cfg.dataDir} ${escapeShellArgs cfg.extraFlags}";
+        ExecStart = ''
+          ${lib.getExe' pkgs.znc "znc"} \
+            --foreground \
+            --datadir ${cfg.dataDir} \
+            ${escapeShellArgs cfg.extraFlags}
+        '';
         ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
         ExecStop = "${pkgs.coreutils}/bin/kill -INT $MAINPID";
         # Hardening
