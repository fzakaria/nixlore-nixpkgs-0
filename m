From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] nixos/smartd: add systemd hardening
Date: Fri, 07 Aug 2026 23:36:47 +0000
Message-ID: <550343.patch.b0108a7cbd42@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/b0108a7cbd42af393d97da0de0ba92e13c63573a
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 nixos/modules/services/monitoring/smartd.nix  | 269 ++++++++++--------
 nixos/tests/smartd.nix                        |   5 +
 3 files changed, 165 insertions(+), 111 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c70887a5514a..f7b4f8ce6dc3 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -197,6 +197,8 @@
 - `security.unprivilegedUsernsClone` has been removed. The option controls a sysctl only provided by the removed -hardened kernels. The removal should only affect users running custom hardened kernels.
   Disabling user-namespace is possible by setting `boot.kernel.sysctl."user.max_user_namespaces"` to zero, but not generally advised, as browsers, like firefox and chrome, and many other user tools use namespaces for sandboxing.
 
+- `services.smartd` has been hardened. This might affect you if you have enabled mail notifications with a sendmail implementation that has unusual requirements.
+
 - The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
 
 - `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 0917ad6b0ce6..d676a0f3f797 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -198,124 +198,171 @@ in
       }
     ];
 
-    systemd.services.smartd = {
-      description = "S.M.A.R.T. Daemon";
-      wantedBy = [ "multi-user.target" ];
-      serviceConfig = {
-        Type = "notify";
-        ExecStart =
-          let
-            host = config.networking.fqdnOrHostName;
-
-            nm = cfg.notifications.mail;
-            ns = cfg.notifications.systembus-notify;
-            nw = cfg.notifications.wall;
-            nx = cfg.notifications.x11;
-
-            smartdNotify = pkgs.writeShellApplication {
-              name = "smartd-notify.sh";
-              runtimeInputs =
-                with pkgs;
-                [
-                  coreutils
-                ]
-                ++ lib.optionals nm.enable [ smartmontools ]
-                ++ lib.optionals ns.enable [ config.systemd.package ]
-                ++ lib.optionals nw.enable [ util-linux ]
-                ++ lib.optionals nx.enable [
-                  gawk
-                  getent
-                  xmessage
-                  config.systemd.package
-                ];
-
-              text = ''
-                ${lib.optionalString nm.enable ''
-                  {
-                  cat << EOF
-                  From: smartd on ${host} <${nm.sender}>
-                  To: ${nm.recipient}
-                  Subject: $SMARTD_SUBJECT
-
-                  $SMARTD_FULLMESSAGE
-                  EOF
-
-                  smartctl -a -d "$SMARTD_DEVICETYPE" "$SMARTD_DEVICE"
-                  } | ${nm.mailer} -i "${nm.recipient}"
-                ''}
-                ${lib.optionalString ns.enable ''
-                  busctl --system emit / net.nuetzlich.SystemNotifications Notify ss \
-                    "Problem detected with disk: $SMARTD_DEVICESTRING" \
-                    "Warning message from smartd is: $SMARTD_MESSAGE"
-                ''}
-                ${lib.optionalString nw.enable ''
-                  {
-                  cat << EOF
-                  Problem detected with disk: $SMARTD_DEVICESTRING
-                  Warning message from smartd is:
-
-                  $SMARTD_MESSAGE
-                  EOF
-                  } | wall 2>/dev/null
-                ''}
-                ${lib.optionalString nx.enable ''
-                  popup() {
-                    printf '%s\n' \
+    systemd.services.smartd =
+      let
+        nm = cfg.notifications.mail;
+        ns = cfg.notifications.systembus-notify;
+        nw = cfg.notifications.wall;
+        nx = cfg.notifications.x11;
+      in
+      {
+        description = "S.M.A.R.T. Daemon";
+        wantedBy = [ "multi-user.target" ];
+        serviceConfig = {
+          Type = "notify";
+          ExecStart =
+            let
+              host = config.networking.fqdnOrHostName;
+
+              smartdNotify = pkgs.writeShellApplication {
+                name = "smartd-notify.sh";
+                runtimeInputs =
+                  with pkgs;
+                  [
+                    coreutils
+                  ]
+                  ++ lib.optionals nm.enable [ smartmontools ]
+                  ++ lib.optionals ns.enable [ config.systemd.package ]
+                  ++ lib.optionals nw.enable [ util-linux ]
+                  ++ lib.optionals nx.enable [
+                    gawk
+                    getent
+                    xmessage
+                    config.systemd.package
+                  ];
+
+                text = ''
+                  ${lib.optionalString nm.enable ''
+                    {
+                    cat << EOF
+                    From: smartd on ${host} <${nm.sender}>
+                    To: ${nm.recipient}
+                    Subject: $SMARTD_SUBJECT
+
+                    $SMARTD_FULLMESSAGE
+                    EOF
+
+                    smartctl -a -d "$SMARTD_DEVICETYPE" "$SMARTD_DEVICE"
+                    } | ${nm.mailer} -i "${nm.recipient}"
+                  ''}
+                  ${lib.optionalString ns.enable ''
+                    busctl --system emit / net.nuetzlich.SystemNotifications Notify ss \
                       "Problem detected with disk: $SMARTD_DEVICESTRING" \
-                      "Warning message from smartd is:" \
-                      "" \
-                      "$SMARTD_FULLMESSAGE" \
-                      | xmessage -file - >/dev/null 2>&1 &
-                  }
-
-                  # See: https://wiki.archlinux.org/title/Desktop_notifications#Send_notifications_to_all_graphical_users
-                  found_session=""
-                  for session in $(loginctl list-sessions --no-legend | awk '{print $1}'); do
-                    session_type=$(loginctl show-session "$session" -p Type --value)
-                    if [ "$session_type" != "x11" ]; then
-                      continue
-                    fi
-                    session_display=$(loginctl show-session "$session" -p Display --value)
-                    session_user=$(loginctl show-session "$session" -p Name --value)
-                    session_home=$(getent passwd "$session_user" | cut -d: -f6)
-                    if [ -z "$session_display" ] || [ ! -r "$session_home/.Xauthority" ]; then
-                      continue
-                    fi
-                    found_session=1
-                    (
-                      # shellcheck disable=SC2030,SC2031
-                      export DISPLAY="$session_display"
-                      export XAUTHORITY="$session_home/.Xauthority"
+                      "Warning message from smartd is: $SMARTD_MESSAGE"
+                  ''}
+                  ${lib.optionalString nw.enable ''
+                    {
+                    cat << EOF
+                    Problem detected with disk: $SMARTD_DEVICESTRING
+                    Warning message from smartd is:
+
+                    $SMARTD_MESSAGE
+                    EOF
+                    } | wall 2>/dev/null
+                  ''}
+                  ${lib.optionalString nx.enable ''
+                    popup() {
+                      printf '%s\n' \
+                        "Problem detected with disk: $SMARTD_DEVICESTRING" \
+                        "Warning message from smartd is:" \
+                        "" \
+                        "$SMARTD_FULLMESSAGE" \
+                        | xmessage -file - >/dev/null 2>&1 &
+                    }
+
+                    # See: https://wiki.archlinux.org/title/Desktop_notifications#Send_notifications_to_all_graphical_users
+                    found_session=""
+                    for session in $(loginctl list-sessions --no-legend | awk '{print $1}'); do
+                      session_type=$(loginctl show-session "$session" -p Type --value)
+                      if [ "$session_type" != "x11" ]; then
+                        continue
+                      fi
+                      session_display=$(loginctl show-session "$session" -p Display --value)
+                      session_user=$(loginctl show-session "$session" -p Name --value)
+                      session_home=$(getent passwd "$session_user" | cut -d: -f6)
+                      if [ -z "$session_display" ] || [ ! -r "$session_home/.Xauthority" ]; then
+                        continue
+                      fi
+                      found_session=1
+                      (
+                        # shellcheck disable=SC2030,SC2031
+                        export DISPLAY="$session_display"
+                        export XAUTHORITY="$session_home/.Xauthority"
+                        popup
+                      )
+                    done
+
+                    if [ -z "$found_session" ]; then
+                      # shellcheck disable=SC2031
+                      export DISPLAY=${nx.display}
                       popup
-                    )
-                  done
-
-                  if [ -z "$found_session" ]; then
-                    # shellcheck disable=SC2031
-                    export DISPLAY=${nx.display}
-                    popup
-                  fi
-                ''}
-              '';
-            };
+                    fi
+                  ''}
+                '';
+              };
 
-            notifyOpts = lib.optionalString (nm.enable || ns.enable || nw.enable || nx.enable) (
-              "-m <nomailer> -M exec ${lib.getExe smartdNotify} "
-              + lib.optionalString cfg.notifications.test "-M test "
-            );
+              notifyOpts = lib.optionalString (nm.enable || ns.enable || nw.enable || nx.enable) (
+                "-m <nomailer> -M exec ${lib.getExe smartdNotify} "
+                + lib.optionalString cfg.notifications.test "-M test "
+              );
 
-            smartdConf = pkgs.writeText "smartd.conf" ''
-              # Autogenerated smartd startup config file
-              DEFAULT ${notifyOpts}${cfg.defaults.monitored}
+              smartdConf = pkgs.writeText "smartd.conf" ''
+                # Autogenerated smartd startup config file
+                DEFAULT ${notifyOpts}${cfg.defaults.monitored}
 
-              ${lib.concatMapStringsSep "\n" (d: "${d.device} ${d.options}") cfg.devices}
+                ${lib.concatMapStringsSep "\n" (d: "${d.device} ${d.options}") cfg.devices}
 
-              ${lib.optionalString cfg.autodetect "DEVICESCAN ${notifyOpts}${cfg.defaults.autodetected}"}
-            '';
-          in
-          "${pkgs.smartmontools}/sbin/smartd ${lib.concatStringsSep " " cfg.extraOptions} --no-fork --configfile=${smartdConf}";
+                ${lib.optionalString cfg.autodetect "DEVICESCAN ${notifyOpts}${cfg.defaults.autodetected}"}
+              '';
+            in
+            "${pkgs.smartmontools}/sbin/smartd ${lib.concatStringsSep " " cfg.extraOptions} --no-fork --configfile=${smartdConf}";
+
+          StateDirectory = "smartd";
+
+          PrivateDevices = false;
+          DevicePolicy = lib.mkIf (!cfg.autodetect) "closed";
+          DeviceAllow = lib.mkIf (!cfg.autodetect) (lib.catAttrs "device" cfg.devices);
+
+          CapabilityBoundingSet = [
+            # Needed to open device nodes regardless of their permissions
+            "CAP_DAC_OVERRIDE"
+            "CAP_DAC_READ_SEARCH"
+            # Needed for NVMe admin commands
+            "CAP_SYS_ADMIN"
+            # Needed for ATA passthrough
+            "CAP_SYS_RAWIO"
+          ];
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateMounts = true;
+          # X11 notifications might need to read /tmp/.X11-unix
+          PrivateTmp = !nx.enable;
+          ProtectClock = true;
+          ProtectControlGroups = true;
+          # X11 notifications might need to read someone's ~/.Xauthority
+          ProtectHome = !nx.enable;
+          ProtectHostname = true;
+          ProtectKernelLogs = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectProc = "invisible";
+          ProtectSystem = "strict";
+          RemoveIPC = true;
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RestrictAddressFamilies = [
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+            "AF_UNIX"
+          ];
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [ "@system-service" ];
+          UMask = "0077";
+        };
       };
-    };
 
     services.systembus-notify.enable = lib.mkDefault cfg.notifications.systembus-notify.enable;
   };
diff --git a/nixos/tests/smartd.nix b/nixos/tests/smartd.nix
index 127d2397327c..4ea35c62e44c 100644
--- a/nixos/tests/smartd.nix
+++ b/nixos/tests/smartd.nix
@@ -91,6 +91,11 @@ in
             ${pkgs.coreutils}/bin/cat > /tmp/smartd-mail.out
           '';
         };
+
+        systemd.services.smartd.serviceConfig = {
+          PrivateTmp = lib.mkForce false;
+          ReadWritePaths = [ "/tmp" ];
+        };
       };
 
       testScript = ''
