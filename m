From: "Majiir Paktu" <majiir@nabaal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nebula: add reload support
Date: Sun, 07 Sep 2025 21:54:28 +0000
Message-ID: <441054.patch.76e269a01c66@nixpkgs.nixlore.dev>
In-Reply-To: <441054@nixpkgs.nixlore.dev>
References: <441054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441054/commits/76e269a01c66e539c6d76f0417913e25936d3b00
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nebula.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
index 36122d45c128..81a50f60bd44 100644
--- a/nixos/modules/services/networking/nebula.nix
+++ b/nixos/modules/services/networking/nebula.nix
@@ -282,6 +282,7 @@ in
               Type = "notify";
               Restart = "always";
               ExecStart = "${netCfg.package}/bin/nebula -config ${configFile}";
+              ExecReload = "${pkgs.coreutils}/bin/kill -s HUP $MAINPID";
               UMask = "0027";
               CapabilityBoundingSet = capabilities;
               AmbientCapabilities = capabilities;
