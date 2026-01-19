From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] nixos/honk: replace systemd `preStart` with `ExecStartPre`
Date: Mon, 19 Jan 2026 14:25:07 +0000
Message-ID: <481640.patch.58ad1969b282@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/58ad1969b282d555762649c41b35734d474de965
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/honk.nix | 29 ++++++++++++++----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/web-apps/honk.nix b/nixos/modules/services/web-apps/honk.nix
index 54abe58e708e..765716cdd1ff 100644
--- a/nixos/modules/services/web-apps/honk.nix
+++ b/nixos/modules/services/web-apps/honk.nix
@@ -129,21 +129,26 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       bindsTo = [ "honk-initdb.service" ];
-      preStart = ''
-        mkdir -p $STATE_DIRECTORY/views
-        ${lib.optionalString (cfg.extraJS != null) "ln -fs ${cfg.extraJS} $STATE_DIRECTORY/views/local.js"}
-        ${lib.optionalString (
-          cfg.extraCSS != null
-        ) "ln -fs ${cfg.extraCSS} $STATE_DIRECTORY/views/local.css"}
-        ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk backup $STATE_DIRECTORY/backup
-        ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk upgrade
-        ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk cleanup
-      '';
       serviceConfig = {
+        ExecStartPre = [
+          "'${lib.getExe cfg.package}' -datadir \"$STATE_DIRECTORY\" -viewdir '${cfg.package}/share/honk' backup \"\${STATE_DIRECTORY}\"/backup"
+          "'${lib.getExe cfg.package}' -datadir \"$STATE_DIRECTORY\" -viewdir '${cfg.package}/share/honk' upgrade"
+          "'${lib.getExe cfg.package}' -datadir \"$STATE_DIRECTORY\" -viewdir '${cfg.package}/share/honk' cleanup"
+        ];
         ExecStart = ''
-          ${lib.getExe cfg.package} -datadir $STATE_DIRECTORY -viewdir ${cfg.package}/share/honk
+          '${lib.getExe cfg.package}' -datadir "$STATE_DIRECTORY" -viewdir '${cfg.package}/share/honk'
         '';
-        StateDirectory = "honk";
+        StateDirectory = [
+          "honk"
+          # "honk/views"
+        ];
+        BindReadOnlyPaths =
+          lib.optionals (cfg.extraJS != null) [
+            "${cfg.extraJS}:/var/lib/honk/views/local.js"
+          ]
+          ++ lib.optionals (cfg.extraCSS != null) [
+            "${cfg.extraCSS}:/var/lib/honk/views/local.css"
+          ];
         DynamicUser = true;
         PrivateTmp = "yes";
         Restart = "on-failure";
