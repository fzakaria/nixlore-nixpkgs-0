From: "ooonea" <35407790+ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/throttled: restart service when configuration changes
Date: Fri, 04 Sep 2026 23:11:24 +0000
Message-ID: <560031.patch.2190f89631ae@nixpkgs.nixlore.dev>
In-Reply-To: <560031@nixpkgs.nixlore.dev>
References: <560031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560031/commits/2190f89631aee93b58415482563004d9df1ea404
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing services.throttled.extraConfig replaces the generated configuration source, but the running service is otherwise left untouched. Track that source so switch-to-configuration restarts throttled when its configuration changes.

Assisted-by: OpenAI Codex (gpt-5.6-sol; gpt-5.6-luna)
Assisted-by: OpenAI Codex (gpt-5.6-terra)
---
 nixos/modules/services/hardware/throttled.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
index c3f391515e5c..1e986becc3bb 100644
--- a/nixos/modules/services/hardware/throttled.nix
+++ b/nixos/modules/services/hardware/throttled.nix
@@ -23,7 +23,10 @@ in
   config = lib.mkIf cfg.enable {
     systemd.packages = [ pkgs.throttled ];
     # The upstream package has this in Install, but that's not enough, see the NixOS manual
-    systemd.services.throttled.wantedBy = [ "multi-user.target" ];
+    systemd.services.throttled = {
+      wantedBy = [ "multi-user.target" ];
+      restartTriggers = [ config.environment.etc."throttled.conf".source ];
+    };
 
     environment.etc."throttled.conf".source =
       if cfg.extraConfig != "" then
