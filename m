From: "june" <me@koi.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/beszel-agent: fix GPU monitoring
Date: Wed, 20 May 2026 22:31:04 +0000
Message-ID: <522405.patch.5e45ba135198@nixpkgs.nixlore.dev>
In-Reply-To: <522405@nixpkgs.nixlore.dev>
References: <522405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522405/commits/5e45ba13519823c48a5dfa9766e4b81db90bbf80
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since PrivateDevices is set to false if smartmon (not required for GPU)
is disabled, beszel can't access the GPU, which results in errors like

> nvidia-smi found no valid GPU data, stopping

---

```nix
{
  systemd.services.beszel-agent.serviceConfig = {
    PrivateDevices = lib.mkForce false;
  };
}
```

fixes the issue
---
 nixos/modules/services/monitoring/beszel-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
index a7f3e425e441..50ccfbdc0dea 100644
--- a/nixos/modules/services/monitoring/beszel-agent.nix
+++ b/nixos/modules/services/monitoring/beszel-agent.nix
@@ -176,7 +176,7 @@ in
 
         LockPersonality = true;
         NoNewPrivileges = !cfg.smartmon.enable;
-        PrivateDevices = !cfg.smartmon.enable;
+        PrivateDevices = false;
         PrivateTmp = true;
         PrivateUsers = !cfg.smartmon.enable && !cfg.environment.SKIP_SYSTEMD;
         ProtectClock = true;
