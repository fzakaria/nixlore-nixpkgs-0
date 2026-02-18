From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/68] prometheus-sabnzbd-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:35 +0000
Message-ID: <491874.patch.699d15c3438b@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/699d15c3438b754684f089c9c7954a4704c3a0aa
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-sabnzbd-exporter/package.nix   | 50 +++++++++++++++++++
 .../prometheus/sabnzbd-exporter.nix           | 50 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 50 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix b/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix
new file mode 100644
index 000000000000..d8bf75af4856
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-sabnzbd-exporter/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  nixosTests,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "sabnzbd_exporter";
+  version = "0.1.80";
+
+  pyproject = false;
+
+  src = fetchFromGitHub {
+    owner = "msroest";
+    repo = pname;
+    tag = version;
+    hash = "sha256-9oL9Zbzzbr0hZjOdkaH86Tho6gaR+/6uAMreLwYzB8o=";
+  };
+
+  propagatedBuildInputs = with python3Packages; [
+    prometheus-client
+    requests
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp sabnzbd_exporter.py $out/bin/
+
+    mkdir -p $out/share/${pname}
+    cp examples/* $out/share/${pname}/
+
+    runHook postInstall
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) sabnzbd;
+  };
+
+  meta = {
+    description = "Prometheus exporter for sabnzbd";
+    homepage = "https://github.com/msroest/sabnzbd_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fugi ];
+    platforms = lib.platforms.all;
+    mainProgram = "sabnzbd_exporter.py";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix b/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
deleted file mode 100644
index d8bf75af4856..000000000000
--- a/pkgs/servers/monitoring/prometheus/sabnzbd-exporter.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-  nixosTests,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "sabnzbd_exporter";
-  version = "0.1.80";
-
-  pyproject = false;
-
-  src = fetchFromGitHub {
-    owner = "msroest";
-    repo = pname;
-    tag = version;
-    hash = "sha256-9oL9Zbzzbr0hZjOdkaH86Tho6gaR+/6uAMreLwYzB8o=";
-  };
-
-  propagatedBuildInputs = with python3Packages; [
-    prometheus-client
-    requests
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin
-    cp sabnzbd_exporter.py $out/bin/
-
-    mkdir -p $out/share/${pname}
-    cp examples/* $out/share/${pname}/
-
-    runHook postInstall
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests.prometheus-exporters) sabnzbd;
-  };
-
-  meta = {
-    description = "Prometheus exporter for sabnzbd";
-    homepage = "https://github.com/msroest/sabnzbd_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fugi ];
-    platforms = lib.platforms.all;
-    mainProgram = "sabnzbd_exporter.py";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3baed98698c0..814af6505cc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-sabnzbd-exporter = callPackage ../servers/monitoring/prometheus/sabnzbd-exporter.nix { };
   prometheus-sachet = callPackage ../servers/monitoring/prometheus/sachet.nix { };
   prometheus-script-exporter = callPackage ../servers/monitoring/prometheus/script-exporter.nix { };
   prometheus-shelly-exporter = callPackage ../servers/monitoring/prometheus/shelly-exporter.nix { };
