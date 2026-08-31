From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/home-assistant: dont stop trying to start
Date: Mon, 31 Aug 2026 17:23:13 +0000
Message-ID: <558477.patch.4ccad09a68e7@nixpkgs.nixlore.dev>
In-Reply-To: <558477@nixpkgs.nixlore.dev>
References: <558477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558477/commits/4ccad09a68e7978a7348cc60a9035b619ec16a58
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With on-failure, home-assistant stops trying to restart after 5 attempts.
For a service as critical as home-assistant (that can handle lights, keylocks etc), I think it's worth
trying as much as possible.
For instance in my case, home-assistant couldn't start because I have
`configWritable = true` and the preStart script would run
`cp --no-preserve=mode ${configFile} "${cfg.configDir}/configuration.yaml"` which would fail because of absence of disk space.

After cleaning up disk space I was surprised not to see home-assistant
back up. Turns out it had exhausted its number of attempts.


If you want to slow down restart, you can add:
```
RestartSteps = 4; # advised by man systemd.service
RestartSec = "1s";
RestartMaxDelaySec = "15s";
```
to the service
---
 nixos/modules/services/home-automation/home-assistant.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
index 6cfa6a955b8a..6c6bb640c766 100644
--- a/nixos/modules/services/home-automation/home-assistant.nix
+++ b/nixos/modules/services/home-automation/home-assistant.nix
@@ -1012,7 +1012,7 @@ in
           User = "hass";
           Group = "hass";
           WorkingDirectory = cfg.configDir;
-          Restart = "on-failure";
+          Restart = "always";
 
           # Signal handling
           # homeassistant/helpers/signal.py
