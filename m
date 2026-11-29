From: "ostermayer" <ostermayer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nginx: signal nginx through systemd after log rotation
Date: Sun, 29 Nov 2026 14:17:56 +0000
Message-ID: <595052.patch.d1b0f88aaa61@nixpkgs.nixlore.dev>
In-Reply-To: <595052@nixpkgs.nixlore.dev>
References: <595052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595052/commits/d1b0f88aaa61180273d3a27f11fc7c8f5073a5aa
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 2f26329e01f9af326eaf8e117766931f05f84531)
---
 nixos/modules/services/web-servers/nginx/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 43b2a60c91ca..41299f79fe7b 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1708,7 +1708,13 @@ in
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
 }
