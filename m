From: "EntropyRoot" <280121182+EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/memos: fix port selection when opening the firewall
Date: Wed, 25 Nov 2026 05:19:18 +0000
Message-ID: <592826.patch.deb1800d0556@nixpkgs.nixlore.dev>
In-Reply-To: <592826@nixpkgs.nixlore.dev>
References: <592826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592826/commits/deb1800d055675229c644b511a05fc717be23799
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/misc/memos.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
index 5e74931c579f..d9075ce26ac9 100644
--- a/nixos/modules/services/misc/memos.nix
+++ b/nixos/modules/services/misc/memos.nix
@@ -93,6 +93,8 @@ in
 
         ::: {.note}
         By default, generated from [](opt-${opt.settings}).
+        When using a custom file with {option}`services.memos.openFirewall`,
+        set `services.memos.settings.MEMOS_PORT` to the port in that file.
         :::
       '';
       example = "/var/lib/memos/memos.env";
@@ -116,9 +118,13 @@ in
       ${cfg.group} = { };
     };
 
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
-      cfg.port
-    ];
+    networking.firewall.allowedTCPPorts =
+      let
+        port = toString (cfg.settings.MEMOS_PORT or "");
+      in
+      lib.mkIf cfg.openFirewall [
+        (if port == "" then 8081 else lib.toInt port)
+      ];
 
     systemd.tmpfiles.settings."10-memos" = {
       "${cfg.dataDir}" = {
