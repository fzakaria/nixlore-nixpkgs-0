From: "Bouke van der Bijl" <i@bou.ke>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tailscale: use = when passing auth key
Date: Tue, 05 May 2026 19:08:08 +0000
Message-ID: <516979.patch.8dae1f871fa9@nixpkgs.nixlore.dev>
In-Reply-To: <516979@nixpkgs.nixlore.dev>
References: <516979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516979/commits/8dae1f871fa9543bf921b83d6c74b1fc11f2254d
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise it triggers the following Tailscale error:

> Error: changing settings via 'tailscale up' requires mentioning all
> non-default flags. To proceed, either re-run your command with --reset or
> use the command below to explicitly mention the current value of
> all non-default settings:
---
 nixos/modules/services/networking/tailscale.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
index 0d3e5ae78429..6ed6f68ac8bb 100644
--- a/nixos/modules/services/networking/tailscale.nix
+++ b/nixos/modules/services/networking/tailscale.nix
@@ -215,7 +215,7 @@ in
               case "$state" in
                 NeedsLogin|NeedsMachineAuth|Stopped)
                   echo "Server needs authentication, sending auth key"
-                  tailscale up --auth-key "$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
+                  tailscale up --auth-key="$(cat ${cfg.authKeyFile})${params}" ${escapeShellArgs cfg.extraUpFlags}
                   ;;
                 Running)
                   echo "Tailscale is running"
