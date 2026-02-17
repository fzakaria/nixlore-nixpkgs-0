From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus: fix `cfg.enableAgentMode`
Date: Tue, 17 Feb 2026 15:47:31 +0000
Message-ID: <491425.patch.5fa83ae2ba4e@nixpkgs.nixlore.dev>
In-Reply-To: <491425@nixpkgs.nixlore.dev>
References: <491425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491425/commits/5fa83ae2ba4e03029ec287e3417ced85f3c938c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Prometheus v3.0.0, the flag to run Prometheus in the Agent mode is
called --agent instead of --enable-feature=agent.

See https://prometheus.io/docs/prometheus/3.9/migration/
and https://prometheus.io/docs/prometheus/3.9/prometheus_agent/

(cherry picked from commit 608565bbc94b4fc1d9021caf147f5723fb873683)
---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index a1b648033134..81c368230d71 100644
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
