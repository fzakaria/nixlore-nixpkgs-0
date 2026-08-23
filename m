From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.grafana: migrate to runTest
Date: Sun, 23 Aug 2026 04:50:28 +0000
Message-ID: <555614.patch.6d9b09d6800d@nixpkgs.nixlore.dev>
In-Reply-To: <555614@nixpkgs.nixlore.dev>
References: <555614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555614/commits/6d9b09d6800df3d2f29de42b73052062d6b3e3a5
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0 rebuilds!

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix                 |   4 +-
 nixos/tests/grafana/basic.nix             | 280 +++++++-------
 nixos/tests/grafana/default.nix           |   8 +-
 nixos/tests/grafana/provision/default.nix | 448 +++++++++++-----------
 4 files changed, 368 insertions(+), 372 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 077989af66f8..9b652e49c709 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -730,7 +730,9 @@ in
   gotify-server = runTest ./gotify-server.nix;
   gotosocial = runTest ./web-apps/gotosocial.nix;
   goupile = runTest ./web-apps/goupile;
-  grafana = handleTest ./grafana { };
+  grafana = import ./grafana {
+    inherit runTest;
+  };
   grafana-to-ntfy = runTest ./grafana-to-ntfy.nix;
   graphite = runTest ./graphite.nix;
   grav = runTest ./web-apps/grav.nix;
diff --git a/nixos/tests/grafana/basic.nix b/nixos/tests/grafana/basic.nix
index 2221960135c5..4f39051d5c53 100644
--- a/nixos/tests/grafana/basic.nix
+++ b/nixos/tests/grafana/basic.nix
@@ -1,156 +1,154 @@
-import ../make-test-python.nix (
-  { lib, pkgs, ... }:
+{ lib, pkgs, ... }:
 
-  let
-    inherit (lib) mkMerge;
+let
+  inherit (lib) mkMerge;
 
-    baseGrafanaConf = {
-      services.grafana = {
-        enable = true;
-        settings = {
-          analytics.reporting_enabled = false;
-
-          server = {
-            http_addr = "::1";
-            domain = "localhost";
-          };
-
-          security = {
-            admin_user = "testadmin";
-            admin_password = "snakeoilpwd";
-            secret_key = "11111111111111111111";
-          };
+  baseGrafanaConf = {
+    services.grafana = {
+      enable = true;
+      settings = {
+        analytics.reporting_enabled = false;
+
+        server = {
+          http_addr = "::1";
+          domain = "localhost";
+        };
+
+        security = {
+          admin_user = "testadmin";
+          admin_password = "snakeoilpwd";
+          secret_key = "11111111111111111111";
         };
       };
     };
-
-    extraNodeConfs = {
-      sqlite = { };
-
-      socket =
-        { config, ... }:
-        {
-          services.grafana.settings.server = {
-            protocol = "socket";
-            socket = "/run/grafana/sock";
-            socket_gid = config.users.groups.nginx.gid;
-          };
-
-          users.users.grafana.extraGroups = [ "nginx" ];
-
-          services.nginx = {
-            enable = true;
-            recommendedProxySettings = true;
-            virtualHosts."_".locations."/".proxyPass = "http://unix:/run/grafana/sock";
-          };
+  };
+
+  extraNodeConfs = {
+    sqlite = { };
+
+    socket =
+      { config, ... }:
+      {
+        services.grafana.settings.server = {
+          protocol = "socket";
+          socket = "/run/grafana/sock";
+          socket_gid = config.users.groups.nginx.gid;
         };
 
-      declarativePlugins = {
-        services.grafana.declarativePlugins = [ pkgs.grafanaPlugins.grafana-clock-panel ];
-      };
+        users.users.grafana.extraGroups = [ "nginx" ];
 
-      postgresql = {
-        services.grafana.settings.database = {
-          host = "[::1]:5432";
-          user = "grafana";
-        };
-        services.postgresql = {
+        services.nginx = {
           enable = true;
-          ensureDatabases = [ "grafana" ];
-          ensureUsers = [
-            {
-              name = "grafana";
-              ensureDBOwnership = true;
-            }
-          ];
+          recommendedProxySettings = true;
+          virtualHosts."_".locations."/".proxyPass = "http://unix:/run/grafana/sock";
         };
-        systemd.services.grafana.after = [ "postgresql.target" ];
       };
 
-      mysql = {
-        services.grafana.settings.database.user = "grafana";
-        services.mysql = {
-          enable = true;
-          ensureDatabases = [ "grafana" ];
-          ensureUsers = [
-            {
-              name = "grafana";
-              ensurePermissions."grafana.*" = "ALL PRIVILEGES";
-            }
-          ];
-          package = pkgs.mariadb;
-        };
-        systemd.services.grafana.after = [ "mysql.service" ];
+    declarativePlugins = {
+      services.grafana.declarativePlugins = [ pkgs.grafanaPlugins.grafana-clock-panel ];
+    };
+
+    postgresql = {
+      services.grafana.settings.database = {
+        host = "[::1]:5432";
+        user = "grafana";
+      };
+      services.postgresql = {
+        enable = true;
+        ensureDatabases = [ "grafana" ];
+        ensureUsers = [
+          {
+            name = "grafana";
+            ensureDBOwnership = true;
+          }
+        ];
       };
+      systemd.services.grafana.after = [ "postgresql.target" ];
     };
 
-    containers = builtins.mapAttrs (
-      _: val:
-      mkMerge [
-        val
-        baseGrafanaConf
-      ]
-    ) extraNodeConfs;
-  in
-  {
-    name = "grafana-basic";
-
-    meta.maintainers = [ ];
-
-    inherit containers;
-
-    testScript = ''
-      start_all()
-
-      with subtest("Declarative plugins installed"):
-          declarativePlugins.wait_for_unit("grafana.service")
-          declarativePlugins.wait_for_open_port(3000, addr="::1")
-          declarativePlugins.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/plugins | grep grafana-clock-panel"
-          )
-          declarativePlugins.shutdown()
-
-      with subtest("Successful API query as admin user with sqlite db"):
-          sqlite.wait_for_unit("grafana.service")
-          sqlite.wait_for_open_port(3000)
-          print(sqlite.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users -i"
-          ))
-          sqlite.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users | grep admin\@localhost"
-          )
-          sqlite.shutdown()
-
-      with subtest("Successful API query as admin user with sqlite db listening on socket"):
-          socket.wait_for_unit("grafana.service")
-          socket.wait_for_open_port(80)
-          print(socket.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]/api/org/users -i"
-          ))
-          socket.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]/api/org/users | grep admin\@localhost"
-          )
-          socket.shutdown()
-
-      with subtest("Successful API query as admin user with postgresql db"):
-          postgresql.wait_for_unit("grafana.service")
-          postgresql.wait_for_unit("postgresql.target")
-          postgresql.wait_for_open_port(3000)
-          postgresql.wait_for_open_port(5432)
-          postgresql.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users | grep admin\@localhost"
-          )
-          postgresql.shutdown()
-
-      with subtest("Successful API query as admin user with mysql db"):
-          mysql.wait_for_unit("grafana.service")
-          mysql.wait_for_unit("mysql.service")
-          mysql.wait_for_open_port(3000)
-          mysql.wait_for_open_port(3306)
-          mysql.succeed(
-              "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users | grep admin\@localhost"
-          )
-          mysql.shutdown()
-    '';
-  }
-)
+    mysql = {
+      services.grafana.settings.database.user = "grafana";
+      services.mysql = {
+        enable = true;
+        ensureDatabases = [ "grafana" ];
+        ensureUsers = [
+          {
+            name = "grafana";
+            ensurePermissions."grafana.*" = "ALL PRIVILEGES";
+          }
+        ];
+        package = pkgs.mariadb;
+      };
+      systemd.services.grafana.after = [ "mysql.service" ];
+    };
+  };
+
+  containers = builtins.mapAttrs (
+    _: val:
+    mkMerge [
+      val
+      baseGrafanaConf
+    ]
+  ) extraNodeConfs;
+in
+{
+  name = "grafana-basic";
+
+  meta.maintainers = [ ];
+
+  inherit containers;
+
+  testScript = ''
+    start_all()
+
+    with subtest("Declarative plugins installed"):
+        declarativePlugins.wait_for_unit("grafana.service")
+        declarativePlugins.wait_for_open_port(3000, addr="::1")
+        declarativePlugins.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/plugins | grep grafana-clock-panel"
+        )
+        declarativePlugins.shutdown()
+
+    with subtest("Successful API query as admin user with sqlite db"):
+        sqlite.wait_for_unit("grafana.service")
+        sqlite.wait_for_open_port(3000)
+        print(sqlite.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users -i"
+        ))
+        sqlite.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users | grep admin\@localhost"
+        )
+        sqlite.shutdown()
+
+    with subtest("Successful API query as admin user with sqlite db listening on socket"):
+        socket.wait_for_unit("grafana.service")
+        socket.wait_for_open_port(80)
+        print(socket.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]/api/org/users -i"
+        ))
+        socket.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]/api/org/users | grep admin\@localhost"
+        )
+        socket.shutdown()
+
+    with subtest("Successful API query as admin user with postgresql db"):
+        postgresql.wait_for_unit("grafana.service")
+        postgresql.wait_for_unit("postgresql.target")
+        postgresql.wait_for_open_port(3000)
+        postgresql.wait_for_open_port(5432)
+        postgresql.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users | grep admin\@localhost"
+        )
+        postgresql.shutdown()
+
+    with subtest("Successful API query as admin user with mysql db"):
+        mysql.wait_for_unit("grafana.service")
+        mysql.wait_for_unit("mysql.service")
+        mysql.wait_for_open_port(3000)
+        mysql.wait_for_open_port(3306)
+        mysql.succeed(
+            "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/org/users | grep admin\@localhost"
+        )
+        mysql.shutdown()
+  '';
+}
diff --git a/nixos/tests/grafana/default.nix b/nixos/tests/grafana/default.nix
index 3342ae05fd96..707882a88e30 100644
--- a/nixos/tests/grafana/default.nix
+++ b/nixos/tests/grafana/default.nix
@@ -1,10 +1,8 @@
 {
-  system ? builtins.currentSystem,
-  config ? { },
-  pkgs ? import ../../.. { inherit system config; },
+  runTest,
 }:
 
 {
-  basic = import ./basic.nix { inherit system pkgs; };
-  provision = import ./provision { inherit system pkgs; };
+  basic = runTest ./basic.nix;
+  provision = runTest ./provision;
 }
diff --git a/nixos/tests/grafana/provision/default.nix b/nixos/tests/grafana/provision/default.nix
index 9109aa58a99a..6686a612fa85 100644
--- a/nixos/tests/grafana/provision/default.nix
+++ b/nixos/tests/grafana/provision/default.nix
@@ -1,249 +1,247 @@
-import ../../make-test-python.nix (
-  { lib, pkgs, ... }:
-
-  let
-    inherit (lib) mkMerge;
-
-    baseGrafanaConf = {
-      services.grafana = {
-        enable = true;
-        provision.enable = true;
-        settings = {
-          analytics.reporting_enabled = false;
-
-          server = {
-            http_addr = "::1";
-            domain = "localhost";
-          };
+{ lib, pkgs, ... }:
 
-          security = {
-            admin_user = "testadmin";
-            admin_password = "$__file{${pkgs.writeText "pwd" "snakeoilpwd"}}";
-            secret_key = "11111111111111111111";
-          };
+let
+  inherit (lib) mkMerge;
+
+  baseGrafanaConf = {
+    services.grafana = {
+      enable = true;
+      provision.enable = true;
+      settings = {
+        analytics.reporting_enabled = false;
+
+        server = {
+          http_addr = "::1";
+          domain = "localhost";
         };
-      };
 
-      systemd.tmpfiles.rules =
-        let
-          dashboard = pkgs.writeText "test.json" (builtins.readFile ./test_dashboard.json);
-        in
-        [
-          "d /var/lib/grafana/dashboards 0700 grafana grafana -"
-          "C+ /var/lib/grafana/dashboards/test.json - - - - ${dashboard}"
-        ];
+        security = {
+          admin_user = "testadmin";
+          admin_password = "$__file{${pkgs.writeText "pwd" "snakeoilpwd"}}";
+          secret_key = "11111111111111111111";
+        };
+      };
     };
 
-    extraNodeConfs = {
-      provisionNix = {
-        services.grafana.provision = {
-          datasources.settings = {
-            apiVersion = 1;
-            datasources = [
+    systemd.tmpfiles.rules =
+      let
+        dashboard = pkgs.writeText "test.json" (builtins.readFile ./test_dashboard.json);
+      in
+      [
+        "d /var/lib/grafana/dashboards 0700 grafana grafana -"
+        "C+ /var/lib/grafana/dashboards/test.json - - - - ${dashboard}"
+      ];
+  };
+
+  extraNodeConfs = {
+    provisionNix = {
+      services.grafana.provision = {
+        datasources.settings = {
+          apiVersion = 1;
+          datasources = [
+            {
+              name = "Test Datasource";
+              type = "testdata";
+              access = "proxy";
+              uid = "test_datasource";
+            }
+          ];
+        };
+
+        dashboards.settings = {
+          apiVersion = 1;
+          providers = [
+            {
+              name = "default";
+              options.path = "/var/lib/grafana/dashboards";
+            }
+          ];
+        };
+
+        alerting = {
+          rules.settings = {
+            groups = [
               {
-                name = "Test Datasource";
-                type = "testdata";
-                access = "proxy";
-                uid = "test_datasource";
+                name = "test_rule_group";
+                folder = "test_folder";
+                interval = "60s";
+                rules = [
+                  {
+                    uid = "test_rule";
+                    title = "Test Rule";
+                    condition = "A";
+                    data = [
+                      {
+                        refId = "A";
+                        datasourceUid = "-100";
+                        model = {
+                          conditions = [
+                            {
+                              evaluator = {
+                                params = [ 3 ];
+                                type = "git";
+                              };
+                              operator.type = "and";
+                              query.params = [ "A" ];
+                              reducer.type = "last";
+                              type = "query";
+                            }
+                          ];
+                          datasource = {
+                            type = "__expr__";
+                            uid = "-100";
+                          };
+                          expression = "1==0";
+                          intervalMs = 1000;
+                          maxDataPoints = 43200;
+                          refId = "A";
+                          type = "math";
+                        };
+                      }
+                    ];
+                    for = "60s";
+                  }
+                ];
               }
             ];
           };
 
-          dashboards.settings = {
-            apiVersion = 1;
-            providers = [
+          contactPoints.settings = {
+            contactPoints = [
               {
-                name = "default";
-                options.path = "/var/lib/grafana/dashboards";
+                name = "Test Contact Point";
+                receivers = [
+                  {
+                    uid = "test_contact_point";
+                    type = "prometheus-alertmanager";
+                    settings.url = "http://localhost:9000";
+                  }
+                ];
               }
             ];
           };
 
-          alerting = {
-            rules.settings = {
-              groups = [
-                {
-                  name = "test_rule_group";
-                  folder = "test_folder";
-                  interval = "60s";
-                  rules = [
-                    {
-                      uid = "test_rule";
-                      title = "Test Rule";
-                      condition = "A";
-                      data = [
-                        {
-                          refId = "A";
-                          datasourceUid = "-100";
-                          model = {
-                            conditions = [
-                              {
-                                evaluator = {
-                                  params = [ 3 ];
-                                  type = "git";
-                                };
-                                operator.type = "and";
-                                query.params = [ "A" ];
-                                reducer.type = "last";
-                                type = "query";
-                              }
-                            ];
-                            datasource = {
-                              type = "__expr__";
-                              uid = "-100";
-                            };
-                            expression = "1==0";
-                            intervalMs = 1000;
-                            maxDataPoints = 43200;
-                            refId = "A";
-                            type = "math";
-                          };
-                        }
-                      ];
-                      for = "60s";
-                    }
-                  ];
-                }
-              ];
-            };
-
-            contactPoints.settings = {
-              contactPoints = [
-                {
-                  name = "Test Contact Point";
-                  receivers = [
-                    {
-                      uid = "test_contact_point";
-                      type = "prometheus-alertmanager";
-                      settings.url = "http://localhost:9000";
-                    }
-                  ];
-                }
-              ];
-            };
-
-            policies.settings = {
-              policies = [
-                {
-                  receiver = "Test Contact Point";
-                }
-              ];
-            };
-
-            templates.settings = {
-              templates = [
-                {
-                  name = "Test Template";
-                  template = "Test message";
-                }
-              ];
-            };
-
-            muteTimings.settings = {
-              muteTimes = [
-                {
-                  name = "Test Mute Timing";
-                }
-              ];
-            };
+          policies.settings = {
+            policies = [
+              {
+                receiver = "Test Contact Point";
+              }
+            ];
           };
-        };
-      };
 
-      provisionYaml = {
-        services.grafana.provision = {
-          datasources.path = ./datasources.yaml;
-          dashboards.path = ./dashboards.yaml;
-          alerting = {
-            rules.path = ./rules.yaml;
-            contactPoints.path = ./contact-points.yaml;
-            policies.path = ./policies.yaml;
-            templates.path = ./templates.yaml;
-            muteTimings.path = ./mute-timings.yaml;
+          templates.settings = {
+            templates = [
+              {
+                name = "Test Template";
+                template = "Test message";
+              }
+            ];
+          };
+
+          muteTimings.settings = {
+            muteTimes = [
+              {
+                name = "Test Mute Timing";
+              }
+            ];
           };
         };
       };
+    };
 
-      provisionYamlDirs =
-        let
-          mkdir = p: pkgs.writeTextDir (baseNameOf p) (builtins.readFile p);
-        in
-        {
-          services.grafana.provision = {
-            datasources.path = mkdir ./datasources.yaml;
-            dashboards.path = mkdir ./dashboards.yaml;
-            alerting = {
-              rules.path = mkdir ./rules.yaml;
-              contactPoints.path = mkdir ./contact-points.yaml;
-              policies.path = mkdir ./policies.yaml;
-              templates.path = mkdir ./templates.yaml;
-              muteTimings.path = mkdir ./mute-timings.yaml;
-            };
-          };
+    provisionYaml = {
+      services.grafana.provision = {
+        datasources.path = ./datasources.yaml;
+        dashboards.path = ./dashboards.yaml;
+        alerting = {
+          rules.path = ./rules.yaml;
+          contactPoints.path = ./contact-points.yaml;
+          policies.path = ./policies.yaml;
+          templates.path = ./templates.yaml;
+          muteTimings.path = ./mute-timings.yaml;
         };
+      };
     };
 
-    containers = builtins.mapAttrs (
-      _: val:
-      mkMerge [
-        val
-        baseGrafanaConf
-      ]
-    ) extraNodeConfs;
-  in
-  {
-    name = "grafana-provision";
-
-    meta.maintainers = [ ];
-
-    inherit containers;
-
-    testScript = ''
-      start_all()
-
-      nodeNix = ("Nix (new format)", provisionNix)
-      nodeYaml = ("Nix (YAML)", provisionYaml)
-      nodeYamlDir = ("Nix (YAML in dirs)", provisionYamlDirs)
-
-      for description, machine in [nodeNix, nodeYaml, nodeYamlDir]:
-          with subtest(f"Should start provision node: {description}"):
-              machine.wait_for_unit("grafana.service")
-              machine.wait_for_open_port(3000, addr="::1")
-
-          with subtest(f"Successful datasource provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/datasources/uid/test_datasource | grep Test\ Datasource"
-              )
-
-          with subtest(f"Successful dashboard provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/dashboards/uid/test_dashboard | grep Test\ Dashboard"
-              )
-
-          with subtest(f"Successful rule provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/alert-rules/test_rule | grep Test\ Rule"
-              )
-
-          with subtest(f"Successful contact point provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
-              )
-
-          with subtest(f"Successful policy provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/policies | grep Test\ Contact\ Point"
-              )
-
-          with subtest(f"Successful template provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/templates | grep Test\ Template"
-              )
-
-          with subtest("Successful mute timings provision with {description}"):
-              machine.wait_until_succeeds(
-                  "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/mute-timings | grep Test\ Mute\ Timing"
-              )
-    '';
-  }
-)
+    provisionYamlDirs =
+      let
+        mkdir = p: pkgs.writeTextDir (baseNameOf p) (builtins.readFile p);
+      in
+      {
+        services.grafana.provision = {
+          datasources.path = mkdir ./datasources.yaml;
+          dashboards.path = mkdir ./dashboards.yaml;
+          alerting = {
+            rules.path = mkdir ./rules.yaml;
+            contactPoints.path = mkdir ./contact-points.yaml;
+            policies.path = mkdir ./policies.yaml;
+            templates.path = mkdir ./templates.yaml;
+            muteTimings.path = mkdir ./mute-timings.yaml;
+          };
+        };
+      };
+  };
+
+  containers = builtins.mapAttrs (
+    _: val:
+    mkMerge [
+      val
+      baseGrafanaConf
+    ]
+  ) extraNodeConfs;
+in
+{
+  name = "grafana-provision";
+
+  meta.maintainers = [ ];
+
+  inherit containers;
+
+  testScript = ''
+    start_all()
+
+    nodeNix = ("Nix (new format)", provisionNix)
+    nodeYaml = ("Nix (YAML)", provisionYaml)
+    nodeYamlDir = ("Nix (YAML in dirs)", provisionYamlDirs)
+
+    for description, machine in [nodeNix, nodeYaml, nodeYamlDir]:
+        with subtest(f"Should start provision node: {description}"):
+            machine.wait_for_unit("grafana.service")
+            machine.wait_for_open_port(3000, addr="::1")
+
+        with subtest(f"Successful datasource provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/datasources/uid/test_datasource | grep Test\ Datasource"
+            )
+
+        with subtest(f"Successful dashboard provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/dashboards/uid/test_dashboard | grep Test\ Dashboard"
+            )
+
+        with subtest(f"Successful rule provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/alert-rules/test_rule | grep Test\ Rule"
+            )
+
+        with subtest(f"Successful contact point provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/contact-points | grep Test\ Contact\ Point"
+            )
+
+        with subtest(f"Successful policy provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/policies | grep Test\ Contact\ Point"
+            )
+
+        with subtest(f"Successful template provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/templates | grep Test\ Template"
+            )
+
+        with subtest("Successful mute timings provision with {description}"):
+            machine.wait_until_succeeds(
+                "curl -sSfN -u testadmin:snakeoilpwd http://[::1]:3000/api/v1/provisioning/mute-timings | grep Test\ Mute\ Timing"
+            )
+  '';
+}
