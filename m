From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: fix `cfg.enableAgentMode`
Date: Mon, 16 Feb 2026 20:03:29 +0000
Message-ID: <491132.patch.608565bbc94b@nixpkgs.nixlore.dev>
In-Reply-To: <491132@nixpkgs.nixlore.dev>
References: <491132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491132/commits/608565bbc94b4fc1d9021caf147f5723fb873683
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Prometheus v3.0.0, the flag to run Prometheus in the Agent mode is
called --agent instead of --enable-feature=agent.

See https://prometheus.io/docs/prometheus/3.9/migration/
and https://prometheus.io/docs/prometheus/3.9/prometheus_agent/
---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 4ad13d9eac08..d85825be5057 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -97,7 +97,7 @@ let
     ++ (
       if (cfg.enableAgentMode) then
         [
-          "--enable-feature=agent"
+          "--agent"
         ]
       else
         [
