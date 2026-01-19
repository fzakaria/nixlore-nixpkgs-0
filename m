From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] nixos/turn-rs: replace systemd `preStart` with `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:08 +0000
Message-ID: <481640.patch.f3ebd0645224@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/f3ebd0645224242c1d4672ef201fff62c7bb0990
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/turn-rs.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/misc/turn-rs.nix b/nixos/modules/services/misc/turn-rs.nix
index b591205417fb..0375c78a7f1d 100644
--- a/nixos/modules/services/misc/turn-rs.nix
+++ b/nixos/modules/services/misc/turn-rs.nix
@@ -68,16 +68,14 @@ in
       enable = true;
       wantedBy = [ "multi-user.target" ];
       description = "Turn-rs Server Daemon";
-      preStart =
-        let
-          configFile = format.generate "turn-rs-config.toml" cfg.settings;
-        in
-        ''
-          ${lib.getExe pkgs.envsubst} -i "${configFile}" -o /run/turn-rs/config.toml
-        '';
       serviceConfig = {
         RuntimeDirectory = "turn-rs";
         EnvironmentFile = lib.optional (cfg.secretFile != null) cfg.secretFile;
+        ExecStartPre =
+          let
+            configFile = format.generate "turn-rs-config.toml" cfg.settings;
+          in
+          "${lib.getExe pkgs.envsubst} -i '${configFile}' -o /run/turn-rs/config.toml";
         ExecStart = "${lib.getExe cfg.package} --config=/run/turn-rs/config.toml";
         DynamicUser = true;
       };
