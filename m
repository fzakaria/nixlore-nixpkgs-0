From: "Matt Moriarity" <matt@mattmoriarity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/ups: add util-linux to upsmon path
Date: Wed, 10 Jun 2026 03:16:12 +0000
Message-ID: <530197.patch.8bb02d755b06@nixpkgs.nixlore.dev>
In-Reply-To: <530197@nixpkgs.nixlore.dev>
References: <530197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530197/commits/8bb02d755b06b30f7271120c01618b0ad253b040
X-GitHub-Login: mjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/ups.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/monitoring/ups.nix b/nixos/modules/services/monitoring/ups.nix
index babddc2ac868..1464a645eb39 100644
--- a/nixos/modules/services/monitoring/ups.nix
+++ b/nixos/modules/services/monitoring/ups.nix
@@ -605,6 +605,10 @@ in
         description = "Uninterruptible Power Supplies (Monitor)";
         after = [ "network.target" ];
         wantedBy = [ "multi-user.target" ];
+        path = [
+          # for wall command
+          pkgs.util-linux
+        ];
         serviceConfig = {
           Type = "notify-reload";
           ExecStartPre = "${createUpsmonConf}";
