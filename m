From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/smartd: replace `dbus-send` with `busctl`
Date: Fri, 07 Aug 2026 23:36:44 +0000
Message-ID: <550343.patch.56dc61ed9015@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/56dc61ed90153909e3054ccb92a65acc739fc331
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index d41facd5d1d1..ed2ff7222039 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -220,7 +220,7 @@ in
                   coreutils
                 ]
                 ++ lib.optionals nm.enable [ smartmontools ]
-                ++ lib.optionals ns.enable [ dbus ]
+                ++ lib.optionals ns.enable [ config.systemd.package ]
                 ++ lib.optionals nw.enable [ util-linux ]
                 ++ lib.optionals nx.enable [ xmessage ];
 
@@ -239,10 +239,9 @@ in
                   } | ${nm.mailer} -i "${nm.recipient}"
                 ''}
                 ${lib.optionalString ns.enable ''
-                  dbus-send --system \
-                    / net.nuetzlich.SystemNotifications.Notify \
-                    "string:Problem detected with disk: $SMARTD_DEVICESTRING" \
-                    "string:Warning message from smartd is: $SMARTD_MESSAGE"
+                  busctl --system emit / net.nuetzlich.SystemNotifications Notify ss \
+                    "Problem detected with disk: $SMARTD_DEVICESTRING" \
+                    "Warning message from smartd is: $SMARTD_MESSAGE"
                 ''}
                 ${lib.optionalString nw.enable ''
                   {
