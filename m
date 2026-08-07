From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] nixos/smartd: query X11 session details from logind
Date: Fri, 07 Aug 2026 23:36:45 +0000
Message-ID: <550343.patch.4c433234c8d0@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/4c433234c8d0c0e8f30c071adfdf9ee5dbf777e6
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 52 ++++++++++++++++----
 1 file changed, 42 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index ed2ff7222039..0917ad6b0ce6 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -222,7 +222,12 @@ in
                 ++ lib.optionals nm.enable [ smartmontools ]
                 ++ lib.optionals ns.enable [ config.systemd.package ]
                 ++ lib.optionals nw.enable [ util-linux ]
-                ++ lib.optionals nx.enable [ xmessage ];
+                ++ lib.optionals nx.enable [
+                  gawk
+                  getent
+                  xmessage
+                  config.systemd.package
+                ];
 
               text = ''
                 ${lib.optionalString nm.enable ''
@@ -254,15 +259,42 @@ in
                   } | wall 2>/dev/null
                 ''}
                 ${lib.optionalString nx.enable ''
-                  export DISPLAY=${nx.display}
-                  {
-                  cat << EOF
-                  Problem detected with disk: $SMARTD_DEVICESTRING
-                  Warning message from smartd is:
-
-                  $SMARTD_FULLMESSAGE
-                  EOF
-                  } | xmessage -file - 2>/dev/null &
+                  popup() {
+                    printf '%s\n' \
+                      "Problem detected with disk: $SMARTD_DEVICESTRING" \
+                      "Warning message from smartd is:" \
+                      "" \
+                      "$SMARTD_FULLMESSAGE" \
+                      | xmessage -file - >/dev/null 2>&1 &
+                  }
+
+                  # See: https://wiki.archlinux.org/title/Desktop_notifications#Send_notifications_to_all_graphical_users
+                  found_session=""
+                  for session in $(loginctl list-sessions --no-legend | awk '{print $1}'); do
+                    session_type=$(loginctl show-session "$session" -p Type --value)
+                    if [ "$session_type" != "x11" ]; then
+                      continue
+                    fi
+                    session_display=$(loginctl show-session "$session" -p Display --value)
+                    session_user=$(loginctl show-session "$session" -p Name --value)
+                    session_home=$(getent passwd "$session_user" | cut -d: -f6)
+                    if [ -z "$session_display" ] || [ ! -r "$session_home/.Xauthority" ]; then
+                      continue
+                    fi
+                    found_session=1
+                    (
+                      # shellcheck disable=SC2030,SC2031
+                      export DISPLAY="$session_display"
+                      export XAUTHORITY="$session_home/.Xauthority"
+                      popup
+                    )
+                  done
+
+                  if [ -z "$found_session" ]; then
+                    # shellcheck disable=SC2031
+                    export DISPLAY=${nx.display}
+                    popup
+                  fi
                 ''}
               '';
             };
