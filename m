From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/68] prometheus-xmpp-alerts: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:49 +0000
Message-ID: <491874.patch.b5f585685185@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/b5f585685185e5ca3cb9685d86f5415d3174a77b
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-xmpp-alerts/package.nix     | 63 +++++++++++++++++++
 .../monitoring/prometheus/xmpp-alerts.nix     | 63 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 63 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/xmpp-alerts.nix

diff --git a/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix b/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix
new file mode 100644
index 000000000000..d1c2bba0bc5e
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-xmpp-alerts/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  prometheus-alertmanager,
+  runCommand,
+  prometheus-xmpp-alerts,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "prometheus-xmpp-alerts";
+  version = "0.6.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jelmer";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-kXcadJnPPhMKF/1CHMLdGCqWouAKDBFTdvPpn80yK4A=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "bs4" "beautifulsoup4"
+  '';
+
+  propagatedBuildInputs = [
+    prometheus-alertmanager
+  ]
+  ++ (with python3Packages; [
+    aiohttp
+    aiohttp-openmetrics
+    beautifulsoup4
+    jinja2
+    slixmpp
+    prometheus-client
+    pyyaml
+  ]);
+
+  nativeCheckInputs = with python3Packages; [
+    setuptools
+    unittestCheckHook
+    pytz
+  ];
+
+  pythonImportsCheck = [ "prometheus_xmpp" ];
+
+  passthru.tests = {
+    binaryWorks = runCommand "${pname}-binary-test" { } ''
+      # Running with --help to avoid it erroring due to a missing config file
+      ${prometheus-xmpp-alerts}/bin/prometheus-xmpp-alerts --help | tee $out
+      grep "usage: prometheus-xmpp-alerts" $out
+    '';
+  };
+
+  meta = {
+    description = "XMPP Web hook for Prometheus";
+    mainProgram = "prometheus-xmpp-alerts";
+    homepage = "https://github.com/jelmer/prometheus-xmpp-alerts";
+    maintainers = with lib.maintainers; [ fpletz ];
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix b/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
deleted file mode 100644
index d1c2bba0bc5e..000000000000
--- a/pkgs/servers/monitoring/prometheus/xmpp-alerts.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  prometheus-alertmanager,
-  runCommand,
-  prometheus-xmpp-alerts,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "prometheus-xmpp-alerts";
-  version = "0.6.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "jelmer";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-kXcadJnPPhMKF/1CHMLdGCqWouAKDBFTdvPpn80yK4A=";
-  };
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace "bs4" "beautifulsoup4"
-  '';
-
-  propagatedBuildInputs = [
-    prometheus-alertmanager
-  ]
-  ++ (with python3Packages; [
-    aiohttp
-    aiohttp-openmetrics
-    beautifulsoup4
-    jinja2
-    slixmpp
-    prometheus-client
-    pyyaml
-  ]);
-
-  nativeCheckInputs = with python3Packages; [
-    setuptools
-    unittestCheckHook
-    pytz
-  ];
-
-  pythonImportsCheck = [ "prometheus_xmpp" ];
-
-  passthru.tests = {
-    binaryWorks = runCommand "${pname}-binary-test" { } ''
-      # Running with --help to avoid it erroring due to a missing config file
-      ${prometheus-xmpp-alerts}/bin/prometheus-xmpp-alerts --help | tee $out
-      grep "usage: prometheus-xmpp-alerts" $out
-    '';
-  };
-
-  meta = {
-    description = "XMPP Web hook for Prometheus";
-    mainProgram = "prometheus-xmpp-alerts";
-    homepage = "https://github.com/jelmer/prometheus-xmpp-alerts";
-    maintainers = with lib.maintainers; [ fpletz ];
-    license = with lib.licenses; [ asl20 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 722b6db6800c..c75be80918b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,8 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-xmpp-alerts = callPackage ../servers/monitoring/prometheus/xmpp-alerts.nix { };
-
   public-inbox = perlPackages.callPackage ../servers/mail/public-inbox { };
 
   pypiserver = with python3Packages; toPythonApplication pypiserver;
