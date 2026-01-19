From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] nixos/webhook: replace systemd `script` with `ExecStart`
Date: Mon, 19 Jan 2026 14:25:53 +0000
Message-ID: <481641.patch.2bf36bf26d4e@nixpkgs.nixlore.dev>
In-Reply-To: <481641@nixpkgs.nixlore.dev>
References: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641/commits/2bf36bf26d4e32b7153eac4be3b7a661441f78e1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/webhook.nix | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/nixos/modules/services/networking/webhook.nix b/nixos/modules/services/networking/webhook.nix
index 6d7d62dcd6fc..12de959b9f2d 100644
--- a/nixos/modules/services/networking/webhook.nix
+++ b/nixos/modules/services/networking/webhook.nix
@@ -208,31 +208,31 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       environment = config.networking.proxy.envVars // cfg.environment;
-      script =
-        let
-          args = [
-            "-ip"
-            cfg.ip
-            "-port"
-            (toString cfg.port)
-            "-urlprefix"
-            cfg.urlPrefix
-          ]
-          ++ concatMap (hook: [
-            "-hooks"
-            hook
-          ]) hookFiles
-          ++ optional cfg.enableTemplates "-template"
-          ++ optional cfg.verbose "-verbose"
-          ++ cfg.extraArgs;
-        in
-        ''
-          ${cfg.package}/bin/webhook ${escapeShellArgs args}
-        '';
       serviceConfig = {
         Restart = "on-failure";
         User = cfg.user;
         Group = cfg.group;
+        ExecStart =
+          let
+            args = [
+              "-ip"
+              cfg.ip
+              "-port"
+              (toString cfg.port)
+              "-urlprefix"
+              cfg.urlPrefix
+            ]
+            ++ concatMap (hook: [
+              "-hooks"
+              hook
+            ]) hookFiles
+            ++ optional cfg.enableTemplates "-template"
+            ++ optional cfg.verbose "-verbose"
+            ++ cfg.extraArgs;
+          in
+          ''
+            ${cfg.package}/bin/webhook ${escapeShellArgs args}
+          '';
       };
     };
   };
