From: "magic_rb" <richard@brezak.sk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nginx: avoid errors when reloading when /tmp got remounted
Date: Fri, 29 Aug 2025 16:21:51 +0000
Message-ID: <438306.patch.ca89a3126254@nixpkgs.nixlore.dev>
In-Reply-To: <438306@nixpkgs.nixlore.dev>
References: <438306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438306/commits/ca89a312625412f4c68200eae9c57daf6d722442
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When reloading the nginx service (e.g. when switching to a new generation), the
reload fails when /tmp got remounted after the service had been started.  This
normally shouldn't occur, but the user may remount /tmp manually.
---
 nixos/modules/services/web-servers/nginx/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index a29ad656cad9..30d4c0692380 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1509,6 +1509,11 @@ in
       '';
 
       startLimitIntervalSec = 60;
+      unitConfig = {
+        # We get errors when reloading the dbus-broker service
+        # if /tmp got remounted after this service started
+        RequiresMountsFor = [ "/tmp" ];
+      };
       serviceConfig = {
         ExecStart = execCommand;
         ExecReload = [
