From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: signal nginx through systemd after log rotation
Date: Thu, 26 Nov 2026 16:36:26 +0000
Message-ID: <593708.patch.69f2d0d0a00f@nixpkgs.nixlore.dev>
In-Reply-To: <593708@nixpkgs.nixlore.dev>
References: <593708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593708/commits/69f2d0d0a00fb852268d09dcb649448509a2ee05
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 2f26329e01f9af326eaf8e117766931f05f84531)
---
 nixos/modules/services/web-servers/nginx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 9bef1b87b5bb..0df9b6b3f433 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1846,7 +1846,13 @@ in
       delaycompress = true;
       # Run postrotate script only once after rotation of all log files:
       sharedscripts = true;
-      postrotate = "[ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`";
+      # systemd picks the process to signal. nginx writes its PID once it handles signals,
+      # so a non-empty PID file only shows that nginx is ready (nginx -t leaves it empty).
+      postrotate = ''
+        if ${config.systemd.package}/bin/systemctl --quiet is-active nginx.service && [ -s /run/nginx/nginx.pid ]; then
+          ${config.systemd.package}/bin/systemctl kill --kill-whom=main --signal=USR1 nginx.service
+        fi
+      '';
     };
   };
   meta.maintainers = [
