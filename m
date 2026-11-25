From: "EntropyRoot" <280121182+EntropyRoot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/memos: fix port selection when opening the firewall
Date: Wed, 25 Nov 2026 05:19:18 +0000
Message-ID: <592826.patch.6fc7ac064f44@nixpkgs.nixlore.dev>
In-Reply-To: <592826@nixpkgs.nixlore.dev>
References: <592826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592826/commits/6fc7ac064f441bab59bbbb435657c04f44d695ac
X-GitHub-Login: EntropyRoot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenAI Codex (GPT-6)
---
 nixos/modules/services/misc/memos.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
index 5e74931c579f..338c7bdacb2b 100644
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
@@ -117,7 +119,7 @@ in
     };
 
     networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [
-      cfg.port
+      (lib.toInt (toString (cfg.settings.MEMOS_PORT or 8081)))
     ];
 
     systemd.tmpfiles.settings."10-memos" = {
