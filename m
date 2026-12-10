From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] nixos/znc: wrap ExecStart, use getExe'
Date: Thu, 10 Dec 2026 17:36:44 +0000
Message-ID: <600436.patch.a99e09e03222@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/a99e09e03222ed2fdc0010c1e950b10dcef63b55
X-GitHub-Login: bfortz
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
