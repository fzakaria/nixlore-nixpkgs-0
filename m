From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] nixos/karakeep: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:13 +0000
Message-ID: <481640.patch.94d988df6ba7@nixpkgs.nixlore.dev>
In-Reply-To: <481640@nixpkgs.nixlore.dev>
References: <481640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481640/commits/94d988df6ba7c872ca65541996f1b8e01bd79fe7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/karakeep.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/web-apps/karakeep.nix b/nixos/modules/services/web-apps/karakeep.nix
index 05a307b2e2c3..612c62e82cd4 100644
--- a/nixos/modules/services/web-apps/karakeep.nix
+++ b/nixos/modules/services/web-apps/karakeep.nix
@@ -205,19 +205,21 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
       partOf = [ "karakeep.service" ];
-      script = ''
-        export HOME="$CACHE_DIRECTORY"
-        exec ${cfg.browser.exe} \
-          --headless --no-sandbox --disable-gpu --disable-dev-shm-usage \
-          --remote-debugging-address=127.0.0.1 \
-          --remote-debugging-port=${toString cfg.browser.port} \
-          --hide-scrollbars \
-          --user-data-dir="$STATE_DIRECTORY"
-      '';
+      environment.HOME = "%C/karakeep";
+
       serviceConfig = {
         Type = "simple";
         Restart = "on-failure";
 
+        ExecStart = ''
+          ${cfg.browser.exe} \
+            --headless --no-sandbox --disable-gpu --disable-dev-shm-usage \
+            --remote-debugging-address=127.0.0.1 \
+            --remote-debugging-port=${toString cfg.browser.port} \
+            --hide-scrollbars \
+            --user-data-dir="''${STATE_DIRECTORY}"
+        '';
+
         CacheDirectory = "karakeep-browser";
         StateDirectory = "karakeep-browser";
 
