From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus: tests: Add basic Selenium test for UI
Date: Sat, 18 Oct 2025 21:42:05 +0000
Message-ID: <453336.patch.79c9b6c5fd59@nixpkgs.nixlore.dev>
In-Reply-To: <453336@nixpkgs.nixlore.dev>
References: <453336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453336/commits/79c9b6c5fd597b183b5793de582aaf2d31dc9efb
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus/default.nix |  1 +
 nixos/tests/prometheus/ui.nix      | 86 ++++++++++++++++++++++++++++++
 2 files changed, 87 insertions(+)
 create mode 100644 nixos/tests/prometheus/ui.nix

diff --git a/nixos/tests/prometheus/default.nix b/nixos/tests/prometheus/default.nix
index 53cfc80e8f64..2a9e81ca7c37 100644
--- a/nixos/tests/prometheus/default.nix
+++ b/nixos/tests/prometheus/default.nix
@@ -8,4 +8,5 @@
   prometheus-pair = runTest ./prometheus-pair.nix;
   pushgateway = runTest ./pushgateway.nix;
   remote-write = runTest ./remote-write.nix;
+  ui = runTest ./ui.nix;
 }
diff --git a/nixos/tests/prometheus/ui.nix b/nixos/tests/prometheus/ui.nix
new file mode 100644
index 000000000000..fb5ddcd58f55
--- /dev/null
+++ b/nixos/tests/prometheus/ui.nix
@@ -0,0 +1,86 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "prometheus-ui";
+
+  nodes = {
+    browser =
+      { config, pkgs, ... }:
+      {
+        environment.systemPackages =
+          let
+            prometheusSeleniumScript =
+              pkgs.writers.writePython3Bin "prometheus-selenium-script"
+                {
+                  libraries = with pkgs.python3Packages; [ selenium ];
+                }
+                ''
+                  from selenium import webdriver
+                  from selenium.webdriver.common.by import By
+                  from selenium.webdriver.firefox.options import Options
+                  from selenium.webdriver.support.ui import WebDriverWait
+
+                  options = Options()
+                  options.add_argument("--headless")
+                  service = webdriver.FirefoxService(executable_path="${lib.getExe pkgs.geckodriver}")  # noqa: E501
+
+                  driver = webdriver.Firefox(options=options, service=service)
+                  driver.implicitly_wait(10)
+                  driver.get("http://prometheus:9090/")
+
+                  wait = WebDriverWait(driver, 60)
+
+                  assert len(driver.find_elements(By.CLASS_NAME, "mantine-AppShell-header")) > 0  # noqa: E501
+                  assert len(driver.find_elements(By.CLASS_NAME, "mantine-AppShell-main")) > 0  # noqa: E501
+
+                  driver.close()
+                '';
+          in
+          with pkgs;
+          [
+            curl
+            firefox-unwrapped
+            geckodriver
+            prometheusSeleniumScript
+          ];
+      };
+
+    prometheus =
+      { config, pkgs, ... }:
+      {
+        networking.firewall.allowedTCPPorts = [ config.services.prometheus.port ];
+
+        services.prometheus = {
+          enable = true;
+          globalConfig.scrape_interval = "2s";
+          scrapeConfigs = [
+            {
+              job_name = "prometheus";
+              static_configs = [
+                {
+                  targets = [
+                    "prometheus1:${toString config.services.prometheus.port}"
+                    "prometheus2:${toString config.services.prometheus.port}"
+                  ];
+                }
+              ];
+            }
+          ];
+        };
+      };
+  };
+
+  testScript = ''
+    prometheus.wait_for_unit("prometheus")
+    prometheus.wait_for_open_port(9090)
+    prometheus.wait_until_succeeds("curl -sSf http://localhost:9090/-/healthy")
+
+    browser.systemctl("start network-online.target")
+    browser.wait_for_unit("network-online.target")
+
+    browser.succeed("curl -kLs http://prometheus:9090/query | grep 'Prometheus Time Series Collection and Processing Server'")
+
+    # Ensure the application is actually rendered by the Javascript
+    browser.succeed("PYTHONUNBUFFERED=1 prometheus-selenium-script")
+  '';
+}
