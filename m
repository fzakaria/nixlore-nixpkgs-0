From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/services.changedetection-io: Add package option
Date: Thu, 13 Nov 2025 03:35:21 +0000
Message-ID: <461136.patch.8afa54ac5d3d@nixpkgs.nixlore.dev>
In-Reply-To: <461136@nixpkgs.nixlore.dev>
References: <461136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461136/commits/8afa54ac5d3d83bbab6a364a43ebe89ba177d879
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/changedetection-io.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index 5104c4384e1d..bb0c554e99a4 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -14,6 +14,8 @@ in
   options.services.changedetection-io = {
     enable = mkEnableOption "changedetection-io";
 
+    package = lib.mkPackageOption pkgs "changedetection-io" { };
+
     user = mkOption {
       default = "changedetection-io";
       type = types.str;
@@ -151,7 +153,7 @@ in
             ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&--disable-web-security=true";
             EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
             ExecStart = ''
-              ${pkgs.changedetection-io}/bin/changedetection.py \
+              ${cfg.package}/bin/changedetection.py \
                 -h ${cfg.listenAddress} -p ${toString cfg.port} -d ${cfg.datastorePath}
             '';
             ProtectHome = true;
