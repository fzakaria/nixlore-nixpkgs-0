From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/prometheus: pushgateway test: Have client wait for network
Date: Thu, 13 Nov 2025 16:27:47 +0000
Message-ID: <461299.patch.bad8fe30ab2c@nixpkgs.nixlore.dev>
In-Reply-To: <461299@nixpkgs.nixlore.dev>
References: <461299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461299/commits/bad8fe30ab2c106afdcce565907fdd902490b8ac
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus/pushgateway.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/tests/prometheus/pushgateway.nix b/nixos/tests/prometheus/pushgateway.nix
index 6b13447085d9..8bd78a2c3aad 100644
--- a/nixos/tests/prometheus/pushgateway.nix
+++ b/nixos/tests/prometheus/pushgateway.nix
@@ -56,6 +56,9 @@
       + "jq '.data.result[0].metric.version' | grep '\"${pkgs.prometheus-pushgateway.version}\"'"
     )
 
+    client.systemctl("start network-online.target")
+    client.wait_for_unit("network-online.target")
+
     # Add a metric and check in Prometheus
     client.wait_until_succeeds(
       "echo 'some_metric 3.14' | curl --data-binary @- http://pushgateway:9091/metrics/job/some_job"
