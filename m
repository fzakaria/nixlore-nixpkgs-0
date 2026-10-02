From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] changedetection-io: 0.53.6 -> 0.60.8
Date: Fri, 02 Oct 2026 08:20:55 +0000
Message-ID: <569349.patch.60af6940bb59@nixpkgs.nixlore.dev>
In-Reply-To: <569349@nixpkgs.nixlore.dev>
References: <569349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569349/commits/60af6940bb592560399eea34527734332196afb5
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update runtime dependencies and restore Apache-2.0 metadata after
upstream removed commercial restrictions. Add unit and service tests,
including both default browser backends, to catch runtime regressions.

💘 Generated with Crush

Assisted-by: Crush:gpt-6-astra
---
 .../by-name/ch/changedetection-io/package.nix | 86 +++++++++++++----
 .../ch/changedetection-io/tests/browser.nix   | 95 +++++++++++++++++++
 .../ch/changedetection-io/tests/default.nix   | 38 ++++++++
 .../ch/changedetection-io/tests/helpers.py    | 53 +++++++++++
 .../ch/changedetection-io/tests/service.nix   | 74 +++++++++++++++
 5 files changed, 325 insertions(+), 21 deletions(-)
 create mode 100644 pkgs/by-name/ch/changedetection-io/tests/browser.nix
 create mode 100644 pkgs/by-name/ch/changedetection-io/tests/default.nix
 create mode 100644 pkgs/by-name/ch/changedetection-io/tests/helpers.py
 create mode 100644 pkgs/by-name/ch/changedetection-io/tests/service.nix

diff --git a/pkgs/by-name/ch/changedetection-io/package.nix b/pkgs/by-name/ch/changedetection-io/package.nix
index 5ea42955ee64..431900167ae2 100644
--- a/pkgs/by-name/ch/changedetection-io/package.nix
+++ b/pkgs/by-name/ch/changedetection-io/package.nix
@@ -1,28 +1,50 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
+  stdenv,
   gitUpdater,
+  testers,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication (finalAttrs: {
   pname = "changedetection-io";
-  version = "0.53.6";
-  format = "setuptools";
+  version = "0.60.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgtlmoon";
     repo = "changedetection.io";
-    tag = version;
-    hash = "sha256-j7Dw6PLGt955wfQNriRHGtsJzCd50xpHJK0fqVvzIY4=";
+    tag = finalAttrs.version;
+    hash = "sha256-gbZEnSBRuLUexuNWNka6K/NY3mwy6Dujx3y/y+7fqaA=";
   };
 
-  pythonRelaxDeps = true;
+  build-system = [ python3Packages.setuptools ];
 
-  propagatedBuildInputs =
-    with python3.pkgs;
+  pythonRelaxDeps = [
+    "apprise"
+    "beautifulsoup4"
+    "chardet"
+    "cryptography"
+    "flask_wtf"
+    "pyppeteer-ng"
+    "selenium"
+    "werkzeug"
+  ];
+
+  pythonRemoveDeps = [
+    "pyppeteerstealth"
+    "pytest"
+    "pytest-flask"
+    "pytest-mock"
+    "pytest-xdist"
+  ];
+
+  dependencies =
+    with python3Packages;
     [
       apprise
+      arrow
       babel
       beautifulsoup4
       blinker
@@ -33,11 +55,11 @@ python3.pkgs.buildPythonApplication rec {
       elementpath
       extruct
       feedgen
+      feedparser
       flask
       flask-babel
       flask-compress
       flask-cors
-      flask-expects-json
       flask-login
       flask-paginate
       flask-restful
@@ -46,17 +68,17 @@ python3.pkgs.buildPythonApplication rec {
       gevent
       greenlet
       inscriptis
-      janus
       jinja2
-      jinja2-time
       jq
       jsonpath-ng
       jsonschema
-      levenshtein
+      linkify-it-py
+      litellm
       loguru
       lxml
       openapi-core
       openpyxl
+      orjson
       paho-mqtt
       panzi-json-logic
       playwright
@@ -64,14 +86,17 @@ python3.pkgs.buildPythonApplication rec {
       price-parser
       psutil
       puremagic
+      pydantic
       pyppeteer-ng
-      # pyppeteerstealth
       python-engineio
       python-socketio
       pytz
+      rank-bm25
+      rapidfuzz
       referencing
       requests
       requests-file
+      segno
       selenium
       timeago
       tzdata
@@ -82,22 +107,41 @@ python3.pkgs.buildPythonApplication rec {
     ++ requests.optional-dependencies.socks
     ++ openapi-core.optional-dependencies.flask;
 
-  # tests can currently not be run in one pytest invocation and without docker
-  doCheck = false;
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    pytest-flask
+    pytest-mock
+    pytest-xdist
+  ];
+
+  # pytest-flask's live_server fixture binds a local port.
+  __darwinAllowLocalNetworking = true;
 
-  pythonImportsCheck = [ "changedetectionio" ];
+  enabledTestPaths = [ "changedetectionio/tests/unit" ];
 
-  passthru.updateScript = gitUpdater { };
+  pythonImportsCheck = [
+    "changedetectionio"
+    "changedetectionio.flask_app"
+    "changedetectionio.model.LLMSettings"
+  ];
+
+  passthru = {
+    updateScript = gitUpdater { };
+    tests = import ./tests {
+      inherit lib stdenv testers;
+      package = finalAttrs.finalPackage;
+    };
+  };
 
   meta = {
     description = "Self-hosted free open source website change detection tracking, monitoring and notification service";
     homepage = "https://github.com/dgtlmoon/changedetection.io";
-    changelog = "https://github.com/dgtlmoon/changedetection.io/releases/tag/${src.tag}";
-    license = lib.licenses.unfree;
+    changelog = "https://github.com/dgtlmoon/changedetection.io/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       mikaelfangel
       thanegill
     ];
     mainProgram = "changedetection.io";
   };
-}
+})
diff --git a/pkgs/by-name/ch/changedetection-io/tests/browser.nix b/pkgs/by-name/ch/changedetection-io/tests/browser.nix
new file mode 100644
index 000000000000..1332792752bd
--- /dev/null
+++ b/pkgs/by-name/ch/changedetection-io/tests/browser.nix
@@ -0,0 +1,95 @@
+{
+  package,
+  browser,
+  image,
+}:
+{ lib, ... }:
+
+let
+  container = "changedetection-io-${browser}";
+in
+{
+  name = container;
+
+  meta.maintainers = [ lib.maintainers.davinci42 ];
+
+  nodes = {
+    website =
+      { ... }:
+      {
+        services.nginx = {
+          enable = true;
+          virtualHosts.localhost.root = "/var/www";
+        };
+        networking.firewall.allowedTCPPorts = [ 80 ];
+      };
+
+    machine =
+      { pkgs, ... }:
+      {
+        services.changedetection-io = {
+          enable = true;
+          inherit package;
+          listenAddress = "127.0.0.1";
+          playwrightSupport = browser == "playwright";
+          webDriverSupport = browser == "webdriver";
+        };
+
+        systemd.services.changedetection-io.environment = {
+          ALLOW_IANA_RESTRICTED_ADDRESSES = "true";
+          DISABLE_VERSION_CHECK = "true";
+        };
+
+        virtualisation = {
+          memorySize = 4096;
+          cores = 2;
+          diskSize = 12288;
+          oci-containers.containers.${container}.imageFile = pkgs.dockerTools.pullImage image;
+        };
+
+        environment.systemPackages = [ pkgs.jq ];
+      };
+  };
+
+  testScript = builtins.readFile ./helpers.py + ''
+    def page(value):
+        html = "<html><body><div id='result'>JavaScript required</div><script>document.getElementById('result').textContent = ['rendered', '" + value + "'].join(' ');</script></body></html>"
+        website.succeed("mkdir -p /var/www; printf %s " + shlex.quote(html) + " > /var/www/index.html")
+
+    start_all()
+
+    try:
+        with subtest("default browser container and service start"):
+            page("original")
+            website.wait_for_unit("nginx.service")
+            machine.wait_for_unit("podman-${container}.service")
+            machine.wait_for_open_port(4444)
+            wait_for_service(machine, "${package.version}")
+            info = json.loads(machine.succeed("podman inspect ${container}"))[0]
+            assert info["State"]["Running"]
+            print("Browser image:", info["ImageName"])
+
+        with subtest("browser renders JavaScript and detects changed content"):
+            address = machine.succeed("getent ahostsv4 website | cut -d ' ' -f 1 | sort -u").strip()
+            url = f"http://{address}/"
+            machine.succeed("curl --fail --silent " + shlex.quote(url) + " | grep -F 'JavaScript required'")
+            machine.fail("curl --fail --silent " + shlex.quote(url) + " | grep -F 'rendered original'")
+            watch = json.loads(api(machine, "watch", {
+                "url": url,
+                "fetch_backend": "html_webdriver",
+                "title": "Browser test",
+            }))["uuid"]
+            api(machine, f"watch/{watch}?recheck=true")
+            wait_for_snapshot(machine, watch, "rendered original", timeout=180)
+            machine.succeed(f"test -s /var/lib/changedetection-io/{watch}/last-screenshot.png")
+            machine.sleep(2)
+            page("updated")
+            api(machine, f"watch/{watch}?recheck=true")
+            wait_for_snapshot(machine, watch, "rendered updated", timeout=180)
+            assert len(json.loads(api(machine, f"watch/{watch}/history"))) >= 2
+            assert not json.loads(api(machine, f"watch/{watch}"))["last_error"]
+    finally:
+        print(machine.execute("journalctl -u changedetection-io.service -u podman-${container}.service --no-pager")[1])
+        print(machine.execute("podman logs ${container}")[1])
+  '';
+}
diff --git a/pkgs/by-name/ch/changedetection-io/tests/default.nix b/pkgs/by-name/ch/changedetection-io/tests/default.nix
new file mode 100644
index 000000000000..32b29d0664a8
--- /dev/null
+++ b/pkgs/by-name/ch/changedetection-io/tests/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  testers,
+  package,
+}:
+
+lib.optionalAttrs stdenv.hostPlatform.isLinux {
+  service = testers.runNixOSTest (import ./service.nix { inherit package; });
+}
+// lib.optionalAttrs (stdenv.hostPlatform.system == "x86_64-linux") {
+  playwright = testers.runNixOSTest (
+    import ./browser.nix {
+      inherit package;
+      browser = "playwright";
+      image = {
+        imageName = "browserless/chrome";
+        imageDigest = "sha256:57d19e414d9fe4ae9d2ab12ba768c97f38d51246c5b31af55a009205c136012f";
+        hash = "sha256-Or2XoaYtVBQKI6lYClk46dL97eKTpm8LAGTQxmmiTPc=";
+        finalImageName = "browserless/chrome";
+        finalImageTag = "latest";
+      };
+    }
+  );
+  webdriver = testers.runNixOSTest (
+    import ./browser.nix {
+      inherit package;
+      browser = "webdriver";
+      image = {
+        imageName = "selenium/standalone-chrome";
+        imageDigest = "sha256:7efe71e7e4a83bdf574b26bd354690928075e8f443223d2ced16a2c208eae1d7";
+        hash = "sha256-FadKny0lZDnm45uGjWVz64qfJzNuJlHBA+f39neP0pw=";
+        finalImageName = "selenium/standalone-chrome";
+        finalImageTag = "latest";
+      };
+    }
+  );
+}
diff --git a/pkgs/by-name/ch/changedetection-io/tests/helpers.py b/pkgs/by-name/ch/changedetection-io/tests/helpers.py
new file mode 100644
index 000000000000..d1875e1ccdec
--- /dev/null
+++ b/pkgs/by-name/ch/changedetection-io/tests/helpers.py
@@ -0,0 +1,53 @@
+import json
+import shlex
+from collections.abc import Mapping
+from typing import Protocol
+
+
+class TestMachine(Protocol):
+    def succeed(self, command: str, /) -> str: ...
+
+    def wait_for_unit(self, unit: str, /) -> None: ...
+
+    def wait_for_open_port(self, port: int, /) -> None: ...
+
+    def wait_until_succeeds(self, command: str, timeout: int = 900) -> str: ...
+
+
+def api_command(path: str) -> str:
+    return "curl --fail --silent --show-error -H @/tmp/api-header " + shlex.quote(
+        "http://127.0.0.1:5000/api/v1/" + path
+    )
+
+
+def api(machine: TestMachine, path: str, data: Mapping[str, object] | None = None) -> str:
+    command = api_command(path)
+    if data is not None:
+        command += " -H 'Content-Type: application/json' --data " + shlex.quote(
+            json.dumps(data)
+        )
+    return machine.succeed(command)
+
+
+def wait_for_service(machine: TestMachine, version: str) -> None:
+    machine.wait_for_unit("changedetection-io.service")
+    machine.wait_for_open_port(5000)
+    _ = machine.wait_until_succeeds(
+        "curl --fail --silent http://127.0.0.1:5000/ > /tmp/homepage"
+    )
+    _ = machine.succeed("grep -F " + shlex.quote(version) + " /tmp/homepage")
+    _ = machine.succeed(
+        "umask 077; jq -r '\"x-api-key: \" + .settings.application.api_access_token' "
+        + "/var/lib/changedetection-io/changedetection.json > /tmp/api-header"
+    )
+
+
+def wait_for_snapshot(
+    machine: TestMachine, watch: str, content: str, timeout: int = 900
+) -> None:
+    _ = machine.wait_until_succeeds(
+        api_command(f"watch/{watch}/history/latest")
+        + " | grep -F "
+        + shlex.quote(content),
+        timeout=timeout,
+    )
diff --git a/pkgs/by-name/ch/changedetection-io/tests/service.nix b/pkgs/by-name/ch/changedetection-io/tests/service.nix
new file mode 100644
index 000000000000..6d5de9e57ab4
--- /dev/null
+++ b/pkgs/by-name/ch/changedetection-io/tests/service.nix
@@ -0,0 +1,74 @@
+{ package }:
+{ lib, ... }:
+
+{
+  name = "changedetection-io";
+
+  meta.maintainers = [ lib.maintainers.davinci42 ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      services.changedetection-io = {
+        enable = true;
+        inherit package;
+        listenAddress = "127.0.0.1";
+      };
+
+      systemd.services.changedetection-io.environment = {
+        ALLOW_IANA_RESTRICTED_ADDRESSES = "true";
+        DISABLE_VERSION_CHECK = "true";
+      };
+
+      services.nginx = {
+        enable = true;
+        virtualHosts.localhost = {
+          listen = [
+            {
+              addr = "127.0.0.1";
+              port = 8080;
+            }
+          ];
+          root = "/var/www";
+        };
+      };
+
+      environment.systemPackages = [ pkgs.jq ];
+      virtualisation.memorySize = 2048;
+    };
+
+  testScript = builtins.readFile ./helpers.py + ''
+    start_all()
+
+    try:
+        with subtest("service starts and serves the web interface"):
+            machine.succeed("mkdir -p /var/www; printf '<html><body>original content</body></html>' > /var/www/index.html")
+            machine.wait_for_unit("nginx.service")
+            wait_for_service(machine, "${package.version}")
+            assert json.loads(api(machine, "systeminfo"))["version"] == "${package.version}"
+            machine.succeed("test $(curl --silent --output /dev/null --write-out '%{http_code}' http://127.0.0.1:5000/api/v1/watch) = 403")
+
+        with subtest("fetch a page and detect changed content"):
+            watch = json.loads(api(machine, "watch", {
+                "url": "http://127.0.0.1:8080/",
+                "fetch_backend": "html_requests",
+                "title": "NixOS test",
+            }))["uuid"]
+            api(machine, f"watch/{watch}?recheck=true")
+            wait_for_snapshot(machine, watch, "original content")
+            machine.succeed("sleep 2; printf '<html><body>updated content</body></html>' > /var/www/index.html")
+            api(machine, f"watch/{watch}?recheck=true")
+            wait_for_snapshot(machine, watch, "updated content")
+            assert len(json.loads(api(machine, f"watch/{watch}/history"))) >= 2
+
+        with subtest("watch and history survive a service restart"):
+            machine.succeed("systemctl restart changedetection-io.service")
+            machine.wait_for_unit("changedetection-io.service")
+            machine.wait_for_open_port(5000)
+            wait_for_snapshot(machine, watch, "updated content")
+            assert json.loads(api(machine, f"watch/{watch}"))["title"] == "NixOS test"
+            assert len(json.loads(api(machine, f"watch/{watch}/history"))) >= 2
+    finally:
+        print(machine.execute("journalctl -u changedetection-io.service --no-pager")[1])
+  '';
+}
