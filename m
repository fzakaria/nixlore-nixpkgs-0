From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/68] prometheus-jmx-httpserver: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:08 +0000
Message-ID: <491874.patch.8bc10098c389@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/8bc10098c3891c5205c6c5c56fbac3e2b816fce6
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-jmx-httpserver/package.nix  | 41 +++++++++++++++++++
 .../monitoring/prometheus/jmx-httpserver.nix  | 41 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-jmx-httpserver/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/jmx-httpserver.nix

diff --git a/pkgs/by-name/pr/prometheus-jmx-httpserver/package.nix b/pkgs/by-name/pr/prometheus-jmx-httpserver/package.nix
new file mode 100644
index 000000000000..e8430aef3339
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-jmx-httpserver/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  jre,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "jmx-prometheus-httpserver";
+  version = "0.15.0";
+
+  jarName = "jmx_prometheus_httpserver-${version}-jar-with-dependencies.jar";
+
+  src = fetchurl {
+    url = "mirror://maven/io/prometheus/jmx/jmx_prometheus_httpserver/${version}/${jarName}";
+    sha256 = "0fr3svn8kjp7bq1wzbkvv5awylwn8b01bngj04zvk7fpzqpgs7mz";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ jre ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/libexec
+    mkdir -p $out/bin
+    cp $src $out/libexec/$jarName
+    makeWrapper "${jre}/bin/java" $out/bin/jmx_prometheus_httpserver --add-flags "-jar $out/libexec/$jarName"
+  '';
+
+  meta = {
+    homepage = "https://github.com/prometheus/jmx_exporter";
+    description = "Process for exposing JMX Beans via HTTP for Prometheus consumption";
+    mainProgram = "jmx_prometheus_httpserver";
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix b/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix
deleted file mode 100644
index e8430aef3339..000000000000
--- a/pkgs/servers/monitoring/prometheus/jmx-httpserver.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  jre,
-  makeWrapper,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "jmx-prometheus-httpserver";
-  version = "0.15.0";
-
-  jarName = "jmx_prometheus_httpserver-${version}-jar-with-dependencies.jar";
-
-  src = fetchurl {
-    url = "mirror://maven/io/prometheus/jmx/jmx_prometheus_httpserver/${version}/${jarName}";
-    sha256 = "0fr3svn8kjp7bq1wzbkvv5awylwn8b01bngj04zvk7fpzqpgs7mz";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/libexec
-    mkdir -p $out/bin
-    cp $src $out/libexec/$jarName
-    makeWrapper "${jre}/bin/java" $out/bin/jmx_prometheus_httpserver --add-flags "-jar $out/libexec/$jarName"
-  '';
-
-  meta = {
-    homepage = "https://github.com/prometheus/jmx_exporter";
-    description = "Process for exposing JMX Beans via HTTP for Prometheus consumption";
-    mainProgram = "jmx_prometheus_httpserver";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aea67530b153..83f8a8c46793 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix { };
   prometheus-json-exporter = callPackage ../servers/monitoring/prometheus/json-exporter.nix { };
   prometheus-junos-czerwonk-exporter =
     callPackage ../servers/monitoring/prometheus/junos-czerwonk-exporter.nix
