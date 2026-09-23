From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] nixos/miniupnpd: use systemd support
Date: Wed, 23 Sep 2026 14:48:48 +0000
Message-ID: <566225.patch.77e80270e8ba@nixpkgs.nixlore.dev>
In-Reply-To: <566225@nixpkgs.nixlore.dev>
References: <566225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566225/commits/77e80270e8baf6c1e72c8a3d493497f4e9b8b128
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/miniupnpd.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/miniupnpd.nix b/nixos/modules/services/networking/miniupnpd.nix
index 4a0b371ba13a..96397ec6c0fd 100644
--- a/nixos/modules/services/networking/miniupnpd.nix
+++ b/nixos/modules/services/networking/miniupnpd.nix
@@ -126,9 +126,8 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${miniupnpd}/bin/miniupnpd -f ${configFile}";
-        PIDFile = "/run/miniupnpd.pid";
-        Type = "forking";
+        ExecStart = "${miniupnpd}/bin/miniupnpd -D -f ${configFile}";
+        Type = "notify";
       };
     };
   };
