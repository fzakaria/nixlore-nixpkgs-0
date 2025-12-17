From: "Minijackson" <minijackson@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/tests: migrate Prometheus to use RFC42
Date: Wed, 17 Dec 2025 18:34:35 +0000
Message-ID: <471743.patch.31178fd00221@nixpkgs.nixlore.dev>
In-Reply-To: <471743@nixpkgs.nixlore.dev>
References: <471743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471743/commits/31178fd002214c828334556b325292768fc4231e
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kthxbye.nix                    |  84 ++++-----
 nixos/tests/prometheus/alertmanager.nix    |  82 +++++----
 nixos/tests/prometheus/config-reload.nix   |  18 +-
 nixos/tests/prometheus/federation.nix      | 204 +++++++++++----------
 nixos/tests/prometheus/prometheus-pair.nix |  62 ++++---
 nixos/tests/prometheus/pushgateway.nix     |  19 +-
 nixos/tests/prometheus/remote-write.nix    |  25 +--
 nixos/tests/prometheus/ui.nix              |  29 +--
 nixos/tests/thanos.nix                     |  72 ++++----
 9 files changed, 315 insertions(+), 280 deletions(-)

diff --git a/nixos/tests/kthxbye.nix b/nixos/tests/kthxbye.nix
index 57f3f4b7e5c6..8ecc2da5d2b1 100644
--- a/nixos/tests/kthxbye.nix
+++ b/nixos/tests/kthxbye.nix
@@ -13,50 +13,52 @@
       services.prometheus = {
         enable = true;
 
-        globalConfig = {
-          scrape_interval = "5s";
-          scrape_timeout = "5s";
-          evaluation_interval = "5s";
-        };
-
-        scrapeConfigs = [
-          {
-            job_name = "prometheus";
+        settings = {
+          global = {
             scrape_interval = "5s";
-            static_configs = [
-              {
-                targets = [ "localhost:9090" ];
-              }
-            ];
-          }
-        ];
+            scrape_timeout = "5s";
+            evaluation_interval = "5s";
+          };
+
+          scrape_configs = [
+            {
+              job_name = "prometheus";
+              scrape_interval = "5s";
+              static_configs = [
+                {
+                  targets = [ "localhost:9090" ];
+                }
+              ];
+            }
+          ];
 
-        rules = [
-          ''
-            groups:
-              - name: test
-                rules:
-                  - alert: node_up
-                    expr: up != 0
-                    for: 5s
-                    labels:
-                      severity: bottom of the barrel
-                    annotations:
-                      summary: node is fine
-          ''
-        ];
+          rule_files = [
+            (pkgs.writeText "prometheus-rules.yml" ''
+              groups:
+                - name: test
+                  rules:
+                    - alert: node_up
+                      expr: up != 0
+                      for: 5s
+                      labels:
+                        severity: bottom of the barrel
+                      annotations:
+                        summary: node is fine
+            '')
+          ];
 
-        alertmanagers = [
-          {
-            static_configs = [
-              {
-                targets = [
-                  "localhost:9093"
-                ];
-              }
-            ];
-          }
-        ];
+          alerting.alertmanagers = [
+            {
+              static_configs = [
+                {
+                  targets = [
+                    "localhost:9093"
+                  ];
+                }
+              ];
+            }
+          ];
+        };
 
         alertmanager = {
           enable = true;
diff --git a/nixos/tests/prometheus/alertmanager.nix b/nixos/tests/prometheus/alertmanager.nix
index 794bbb8aab90..0b6877593ce1 100644
--- a/nixos/tests/prometheus/alertmanager.nix
+++ b/nixos/tests/prometheus/alertmanager.nix
@@ -13,46 +13,48 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-
-          alertmanagers = [
-            {
-              scheme = "http";
-              static_configs = [
-                { targets = [ "alertmanager:${toString config.services.prometheus.alertmanager.port}" ]; }
-              ];
-            }
-          ];
-
-          rules = [
-            ''
-              groups:
-                - name: test
-                  rules:
-                    - alert: InstanceDown
-                      expr: up == 0
-                      for: 5s
-                      labels:
-                        severity: page
-                      annotations:
-                        summary: "Instance {{ $labels.instance }} down"
-            ''
-          ];
-
-          scrapeConfigs = [
-            {
-              job_name = "alertmanager";
-              static_configs = [
-                { targets = [ "alertmanager:${toString config.services.prometheus.alertmanager.port}" ]; }
-              ];
-            }
-            {
-              job_name = "node";
-              static_configs = [
-                { targets = [ "node:${toString config.services.prometheus.exporters.node.port}" ]; }
-              ];
-            }
-          ];
+          settings = {
+            global.scrape_interval = "2s";
+
+            alerting.alertmanagers = [
+              {
+                scheme = "http";
+                static_configs = [
+                  { targets = [ "alertmanager:${toString config.services.prometheus.alertmanager.port}" ]; }
+                ];
+              }
+            ];
+
+            rule_files = [
+              (pkgs.writeText "prometheus-rules.yml" ''
+                groups:
+                  - name: test
+                    rules:
+                      - alert: InstanceDown
+                        expr: up == 0
+                        for: 5s
+                        labels:
+                          severity: page
+                        annotations:
+                          summary: "Instance {{ $labels.instance }} down"
+              '')
+            ];
+
+            scrape_configs = [
+              {
+                job_name = "alertmanager";
+                static_configs = [
+                  { targets = [ "alertmanager:${toString config.services.prometheus.alertmanager.port}" ]; }
+                ];
+              }
+              {
+                job_name = "node";
+                static_configs = [
+                  { targets = [ "node:${toString config.services.prometheus.exporters.node.port}" ]; }
+                ];
+              }
+            ];
+          };
         };
       };
 
diff --git a/nixos/tests/prometheus/config-reload.nix b/nixos/tests/prometheus/config-reload.nix
index bb20d249fe9c..937342c0699b 100644
--- a/nixos/tests/prometheus/config-reload.nix
+++ b/nixos/tests/prometheus/config-reload.nix
@@ -12,13 +12,15 @@
         services.prometheus = {
           enable = true;
           enableReload = true;
-          globalConfig.scrape_interval = "2s";
-          scrapeConfigs = [
-            {
-              job_name = "prometheus";
-              static_configs = [ { targets = [ "prometheus:${toString config.services.prometheus.port}" ]; } ];
-            }
-          ];
+          settings = {
+            global.scrape_interval = "2s";
+            scrape_configs = [
+              {
+                job_name = "prometheus";
+                static_configs = [ { targets = [ "prometheus:${toString config.services.prometheus.port}" ]; } ];
+              }
+            ];
+          };
         };
 
         specialisation = {
@@ -29,7 +31,7 @@
               # This configuration just adds a new prometheus job
               # to scrape the node_exporter metrics of the s3 machine.
               services.prometheus = {
-                scrapeConfigs = [
+                settings.scrape_configs = [
                   {
                     job_name = "node";
                     static_configs = [
diff --git a/nixos/tests/prometheus/federation.nix b/nixos/tests/prometheus/federation.nix
index e81418dfba93..bfc7104183a5 100644
--- a/nixos/tests/prometheus/federation.nix
+++ b/nixos/tests/prometheus/federation.nix
@@ -11,42 +11,45 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-
-          scrapeConfigs = [
-            {
-              job_name = "federate";
-              honor_labels = true;
-              metrics_path = "/federate";
-
-              params = {
-                "match[]" = [
-                  "{job=\"node\"}"
-                  "{job=\"prometheus\"}"
-                ];
-              };
 
-              static_configs = [
-                {
-                  targets = [
-                    "prometheus1:${toString config.services.prometheus.port}"
-                    "prometheus2:${toString config.services.prometheus.port}"
-                  ];
-                }
-              ];
-            }
-            {
-              job_name = "prometheus";
-              static_configs = [
-                {
-                  targets = [
-                    "global1:${toString config.services.prometheus.port}"
-                    "global2:${toString config.services.prometheus.port}"
+          settings = {
+            global.scrape_interval = "2s";
+
+            scrape_configs = [
+              {
+                job_name = "federate";
+                honor_labels = true;
+                metrics_path = "/federate";
+
+                params = {
+                  "match[]" = [
+                    "{job=\"node\"}"
+                    "{job=\"prometheus\"}"
                   ];
-                }
-              ];
-            }
-          ];
+                };
+
+                static_configs = [
+                  {
+                    targets = [
+                      "prometheus1:${toString config.services.prometheus.port}"
+                      "prometheus2:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+              {
+                job_name = "prometheus";
+                static_configs = [
+                  {
+                    targets = [
+                      "global1:${toString config.services.prometheus.port}"
+                      "global2:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
         };
       };
 
@@ -59,42 +62,45 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-
-          scrapeConfigs = [
-            {
-              job_name = "federate";
-              honor_labels = true;
-              metrics_path = "/federate";
-
-              params = {
-                "match[]" = [
-                  "{job=\"node\"}"
-                  "{job=\"prometheus\"}"
-                ];
-              };
 
-              static_configs = [
-                {
-                  targets = [
-                    "prometheus1:${toString config.services.prometheus.port}"
-                    "prometheus2:${toString config.services.prometheus.port}"
-                  ];
-                }
-              ];
-            }
-            {
-              job_name = "prometheus";
-              static_configs = [
-                {
-                  targets = [
-                    "global1:${toString config.services.prometheus.port}"
-                    "global2:${toString config.services.prometheus.port}"
+          settings = {
+            global.scrape_interval = "2s";
+
+            scrape_configs = [
+              {
+                job_name = "federate";
+                honor_labels = true;
+                metrics_path = "/federate";
+
+                params = {
+                  "match[]" = [
+                    "{job=\"node\"}"
+                    "{job=\"prometheus\"}"
                   ];
-                }
-              ];
-            }
-          ];
+                };
+
+                static_configs = [
+                  {
+                    targets = [
+                      "prometheus1:${toString config.services.prometheus.port}"
+                      "prometheus2:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+              {
+                job_name = "prometheus";
+                static_configs = [
+                  {
+                    targets = [
+                      "global1:${toString config.services.prometheus.port}"
+                      "global2:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
         };
       };
 
@@ -107,20 +113,23 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-
-          scrapeConfigs = [
-            {
-              job_name = "node";
-              static_configs = [
-                { targets = [ "node1:${toString config.services.prometheus.exporters.node.port}" ]; }
-              ];
-            }
-            {
-              job_name = "prometheus";
-              static_configs = [ { targets = [ "prometheus1:${toString config.services.prometheus.port}" ]; } ];
-            }
-          ];
+
+          settings = {
+            global.scrape_interval = "2s";
+
+            scrape_configs = [
+              {
+                job_name = "node";
+                static_configs = [
+                  { targets = [ "node1:${toString config.services.prometheus.exporters.node.port}" ]; }
+                ];
+              }
+              {
+                job_name = "prometheus";
+                static_configs = [ { targets = [ "prometheus1:${toString config.services.prometheus.port}" ]; } ];
+              }
+            ];
+          };
         };
       };
 
@@ -133,20 +142,23 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-
-          scrapeConfigs = [
-            {
-              job_name = "node";
-              static_configs = [
-                { targets = [ "node2:${toString config.services.prometheus.exporters.node.port}" ]; }
-              ];
-            }
-            {
-              job_name = "prometheus";
-              static_configs = [ { targets = [ "prometheus2:${toString config.services.prometheus.port}" ]; } ];
-            }
-          ];
+
+          settings = {
+            global.scrape_interval = "2s";
+
+            scrape_configs = [
+              {
+                job_name = "node";
+                static_configs = [
+                  { targets = [ "node2:${toString config.services.prometheus.exporters.node.port}" ]; }
+                ];
+              }
+              {
+                job_name = "prometheus";
+                static_configs = [ { targets = [ "prometheus2:${toString config.services.prometheus.port}" ]; } ];
+              }
+            ];
+          };
         };
       };
 
diff --git a/nixos/tests/prometheus/prometheus-pair.nix b/nixos/tests/prometheus/prometheus-pair.nix
index 48300f926858..e45fc905501e 100644
--- a/nixos/tests/prometheus/prometheus-pair.nix
+++ b/nixos/tests/prometheus/prometheus-pair.nix
@@ -13,23 +13,26 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
           extraFlags = [
             "--storage.tsdb.min-block-duration=15s"
           ];
-          scrapeConfigs = [
-            {
-              job_name = "prometheus";
-              static_configs = [
-                {
-                  targets = [
-                    "prometheus1:${toString config.services.prometheus.port}"
-                    "prometheus2:${toString config.services.prometheus.port}"
-                  ];
-                }
-              ];
-            }
-          ];
+
+          settings = {
+            global.scrape_interval = "2s";
+            scrape_configs = [
+              {
+                job_name = "prometheus";
+                static_configs = [
+                  {
+                    targets = [
+                      "prometheus1:${toString config.services.prometheus.port}"
+                      "prometheus2:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
         };
       };
 
@@ -42,23 +45,26 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
           extraFlags = [
             "--storage.tsdb.min-block-duration=15s"
           ];
-          scrapeConfigs = [
-            {
-              job_name = "prometheus";
-              static_configs = [
-                {
-                  targets = [
-                    "prometheus1:${toString config.services.prometheus.port}"
-                    "prometheus2:${toString config.services.prometheus.port}"
-                  ];
-                }
-              ];
-            }
-          ];
+
+          settings = {
+            global.scrape_interval = "2s";
+            scrape_configs = [
+              {
+                job_name = "prometheus";
+                static_configs = [
+                  {
+                    targets = [
+                      "prometheus1:${toString config.services.prometheus.port}"
+                      "prometheus2:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
         };
       };
   };
diff --git a/nixos/tests/prometheus/pushgateway.nix b/nixos/tests/prometheus/pushgateway.nix
index 8bd78a2c3aad..f7000fdea9ef 100644
--- a/nixos/tests/prometheus/pushgateway.nix
+++ b/nixos/tests/prometheus/pushgateway.nix
@@ -13,14 +13,17 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-
-          scrapeConfigs = [
-            {
-              job_name = "pushgateway";
-              static_configs = [ { targets = [ "pushgateway:9091" ]; } ];
-            }
-          ];
+
+          settings = {
+            global.scrape_interval = "2s";
+
+            scrape_configs = [
+              {
+                job_name = "pushgateway";
+                static_configs = [ { targets = [ "pushgateway:9091" ]; } ];
+              }
+            ];
+          };
         };
       };
 
diff --git a/nixos/tests/prometheus/remote-write.nix b/nixos/tests/prometheus/remote-write.nix
index 23458c737e1a..cf3c50b3d9bf 100644
--- a/nixos/tests/prometheus/remote-write.nix
+++ b/nixos/tests/prometheus/remote-write.nix
@@ -11,7 +11,7 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
+          settings.global.scrape_interval = "2s";
 
           extraFlags = [ "--web.enable-remote-write-receiver" ];
         };
@@ -26,18 +26,21 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
 
-          remoteWrite = [ { url = "http://receiver:9090/api/v1/write"; } ];
+          settings = {
+            global.scrape_interval = "2s";
 
-          scrapeConfigs = [
-            {
-              job_name = "node";
-              static_configs = [
-                { targets = [ "node:${toString config.services.prometheus.exporters.node.port}" ]; }
-              ];
-            }
-          ];
+            remote_write = [ { url = "http://receiver:9090/api/v1/write"; } ];
+
+            scrape_configs = [
+              {
+                job_name = "node";
+                static_configs = [
+                  { targets = [ "node:${toString config.services.prometheus.exporters.node.port}" ]; }
+                ];
+              }
+            ];
+          };
         };
       };
 
diff --git a/nixos/tests/prometheus/ui.nix b/nixos/tests/prometheus/ui.nix
index b46766ffd253..0d222e5208ea 100644
--- a/nixos/tests/prometheus/ui.nix
+++ b/nixos/tests/prometheus/ui.nix
@@ -115,19 +115,22 @@
 
         services.prometheus = {
           enable = true;
-          globalConfig.scrape_interval = "2s";
-          scrapeConfigs = [
-            {
-              job_name = "prometheus";
-              static_configs = [
-                {
-                  targets = [
-                    "prometheus:${toString config.services.prometheus.port}"
-                  ];
-                }
-              ];
-            }
-          ];
+
+          settings = {
+            global.scrape_interval = "2s";
+            scrape_configs = [
+              {
+                job_name = "prometheus";
+                static_configs = [
+                  {
+                    targets = [
+                      "prometheus:${toString config.services.prometheus.port}"
+                    ];
+                  }
+                ];
+              }
+            ];
+          };
         };
       };
   };
diff --git a/nixos/tests/thanos.nix b/nixos/tests/thanos.nix
index b4b58a8e60b9..4addd9e12e70 100644
--- a/nixos/tests/thanos.nix
+++ b/nixos/tests/thanos.nix
@@ -50,40 +50,42 @@ in
         services.prometheus = {
           enable = true;
           enableReload = true;
-          scrapeConfigs = [
-            {
-              job_name = "prometheus";
-              static_configs = [
-                {
-                  targets = [ "127.0.0.1:${toString queryPort}" ];
-                  labels = {
-                    instance = "localhost";
-                  };
-                }
-              ];
-            }
-            {
-              job_name = "pushgateway";
-              scrape_interval = "1s";
-              static_configs = [
-                {
-                  targets = [ "127.0.0.1:${toString pushgwPort}" ];
-                }
-              ];
-            }
-          ];
-          rules = [
-            ''
-              groups:
-                - name: test
-                  rules:
-                    - record: testrule
-                      expr: count(up{job="prometheus"})
-            ''
-          ];
-          globalConfig = {
-            external_labels = {
-              some_label = "required by thanos";
+          settings = {
+            scrape_configs = [
+              {
+                job_name = "prometheus";
+                static_configs = [
+                  {
+                    targets = [ "127.0.0.1:${toString queryPort}" ];
+                    labels = {
+                      instance = "localhost";
+                    };
+                  }
+                ];
+              }
+              {
+                job_name = "pushgateway";
+                scrape_interval = "1s";
+                static_configs = [
+                  {
+                    targets = [ "127.0.0.1:${toString pushgwPort}" ];
+                  }
+                ];
+              }
+            ];
+            rule_files = [
+              (pkgs.writeText "prometheus-rules.yml" ''
+                groups:
+                  - name: test
+                    rules:
+                      - record: testrule
+                        expr: count(up{job="prometheus"})
+              '')
+            ];
+            global = {
+              external_labels = {
+                some_label = "required by thanos";
+              };
             };
           };
           extraFlags = [
@@ -141,7 +143,7 @@ in
               # This configuration just adds a new prometheus job
               # to scrape the node_exporter metrics of the garage machine.
               services.prometheus = {
-                scrapeConfigs = [
+                settings.scrape_configs = [
                   {
                     job_name = "garage-node_exporter";
                     static_configs = [
