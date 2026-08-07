From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/smartd: use `writeShellApplication` for notify script
Date: Fri, 07 Aug 2026 23:36:43 +0000
Message-ID: <550343.patch.dc5efb21f303@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/dc5efb21f30372d0407523c7713a991e7fd83c16
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 101 +++++++++++--------
 1 file changed, 57 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 5aba9bd316cc..d41facd5d1d1 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -212,52 +212,65 @@ in
             nw = cfg.notifications.wall;
             nx = cfg.notifications.x11;
 
-            smartdNotify = pkgs.writeScript "smartd-notify.sh" ''
-              #! ${pkgs.runtimeShell}
-              ${lib.optionalString nm.enable ''
-                {
-                ${pkgs.coreutils}/bin/cat << EOF
-                From: smartd on ${host} <${nm.sender}>
-                To: ${nm.recipient}
-                Subject: $SMARTD_SUBJECT
-
-                $SMARTD_FULLMESSAGE
-                EOF
-
-                ${pkgs.smartmontools}/sbin/smartctl -a -d "$SMARTD_DEVICETYPE" "$SMARTD_DEVICE"
-                } | ${nm.mailer} -i "${nm.recipient}"
-              ''}
-              ${lib.optionalString ns.enable ''
-                ${pkgs.dbus}/bin/dbus-send --system \
-                  / net.nuetzlich.SystemNotifications.Notify \
-                  "string:Problem detected with disk: $SMARTD_DEVICESTRING" \
-                  "string:Warning message from smartd is: $SMARTD_MESSAGE"
-              ''}
-              ${lib.optionalString nw.enable ''
-                {
-                ${pkgs.coreutils}/bin/cat << EOF
-                Problem detected with disk: $SMARTD_DEVICESTRING
-                Warning message from smartd is:
-
-                $SMARTD_MESSAGE
-                EOF
-                } | ${pkgs.util-linux}/bin/wall 2>/dev/null
-              ''}
-              ${lib.optionalString nx.enable ''
-                export DISPLAY=${nx.display}
-                {
-                ${pkgs.coreutils}/bin/cat << EOF
-                Problem detected with disk: $SMARTD_DEVICESTRING
-                Warning message from smartd is:
-
-                $SMARTD_FULLMESSAGE
-                EOF
-                } | ${pkgs.xmessage}/bin/xmessage -file - 2>/dev/null &
-              ''}
-            '';
+            smartdNotify = pkgs.writeShellApplication {
+              name = "smartd-notify.sh";
+              runtimeInputs =
+                with pkgs;
+                [
+                  coreutils
+                ]
+                ++ lib.optionals nm.enable [ smartmontools ]
+                ++ lib.optionals ns.enable [ dbus ]
+                ++ lib.optionals nw.enable [ util-linux ]
+                ++ lib.optionals nx.enable [ xmessage ];
+
+              text = ''
+                ${lib.optionalString nm.enable ''
+                  {
+                  cat << EOF
+                  From: smartd on ${host} <${nm.sender}>
+                  To: ${nm.recipient}
+                  Subject: $SMARTD_SUBJECT
+
+                  $SMARTD_FULLMESSAGE
+                  EOF
+
+                  smartctl -a -d "$SMARTD_DEVICETYPE" "$SMARTD_DEVICE"
+                  } | ${nm.mailer} -i "${nm.recipient}"
+                ''}
+                ${lib.optionalString ns.enable ''
+                  dbus-send --system \
+                    / net.nuetzlich.SystemNotifications.Notify \
+                    "string:Problem detected with disk: $SMARTD_DEVICESTRING" \
+                    "string:Warning message from smartd is: $SMARTD_MESSAGE"
+                ''}
+                ${lib.optionalString nw.enable ''
+                  {
+                  cat << EOF
+                  Problem detected with disk: $SMARTD_DEVICESTRING
+                  Warning message from smartd is:
+
+                  $SMARTD_MESSAGE
+                  EOF
+                  } | wall 2>/dev/null
+                ''}
+                ${lib.optionalString nx.enable ''
+                  export DISPLAY=${nx.display}
+                  {
+                  cat << EOF
+                  Problem detected with disk: $SMARTD_DEVICESTRING
+                  Warning message from smartd is:
+
+                  $SMARTD_FULLMESSAGE
+                  EOF
+                  } | xmessage -file - 2>/dev/null &
+                ''}
+              '';
+            };
 
             notifyOpts = lib.optionalString (nm.enable || ns.enable || nw.enable || nx.enable) (
-              "-m <nomailer> -M exec ${smartdNotify} " + lib.optionalString cfg.notifications.test "-M test "
+              "-m <nomailer> -M exec ${lib.getExe smartdNotify} "
+              + lib.optionalString cfg.notifications.test "-M test "
             );
 
             smartdConf = pkgs.writeText "smartd.conf" ''
