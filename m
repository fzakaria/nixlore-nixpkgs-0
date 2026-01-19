From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] nixos/rosenpass: replace systemd `preStart` with `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:09 +0000
Message-ID: <481640.patch.30b2fb66e6e1@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/30b2fb66e6e1b79c4b1474856d3713671142e2da
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/rosenpass.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/rosenpass.nix b/nixos/modules/services/networking/rosenpass.nix
index 2ad2196179f8..e97a3da1063d 100644
--- a/nixos/modules/services/networking/rosenpass.nix
+++ b/nixos/modules/services/networking/rosenpass.nix
@@ -235,15 +235,12 @@ in
             "pqsk:${cfg.settings.secret_key}"
             "pqpk:${cfg.settings.public_key}"
           ];
+          ExecStartPre = "${getExe pkgs.envsubst} -i '${config}' -o \"$CONFIG\"";
+          ExecStart = "${lib.getExe cfg.package} exchange-config \"$CONFIG\"";
         };
 
         # See <https://www.freedesktop.org/software/systemd/man/systemd.unit.html#Specifiers>
         environment.CONFIG = "%t/${serviceConfig.RuntimeDirectory}/config.toml";
-
-        script = ''
-          ${getExe pkgs.envsubst} -i ${config} -o "$CONFIG"
-          rosenpass exchange-config "$CONFIG"
-        '';
       };
   };
 }
