From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/xinetd: Remove lib.getExe evaluation warning
Date: Sun, 13 Sep 2026 20:50:46 +0000
Message-ID: <563006.patch.cf86db3d7b22@nixpkgs.nixlore.dev>
In-Reply-To: <563006@nixpkgs.nixlore.dev>
References: <563006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563006/commits/cf86db3d7b22e0a2590e9def3f438cb4d05a32ec
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/xinetd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xinetd.nix b/nixos/modules/services/networking/xinetd.nix
index f1be424e075a..555022931e3a 100644
--- a/nixos/modules/services/networking/xinetd.nix
+++ b/nixos/modules/services/networking/xinetd.nix
@@ -143,7 +143,7 @@ in
       description = "xinetd server";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      serviceConfig.ExecStart = "${lib.getExe pkgs.xinetd} -syslog daemon -dontfork -stayalive -f ${configFile}";
+      serviceConfig.ExecStart = "${lib.getExe' pkgs.xinetd "xinetd"} -syslog daemon -dontfork -stayalive -f ${configFile}";
     };
   };
 }
