From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/68] prometheus-varnish-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:46 +0000
Message-ID: <491874.patch.1320952b664d@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/1320952b664d72d39137bc8932f768a56c520f0c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-varnish-exporter/package.nix   | 39 +++++++++++++++++++
 .../prometheus/varnish-exporter.nix           | 39 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 39 insertions(+), 40 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-varnish-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/varnish-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-varnish-exporter/package.nix b/pkgs/by-name/pr/prometheus-varnish-exporter/package.nix
new file mode 100644
index 000000000000..772069ddeb06
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-varnish-exporter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  varnish,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "prometheus_varnish_exporter";
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "jonnenauha";
+    repo = "prometheus_varnish_exporter";
+    rev = version;
+    hash = "sha256-1sUzKLNkLP/eX0wYSestMAJpjAmX1iimjYoFYb6Mgpc=";
+  };
+
+  vendorHash = "sha256-P2fR0U2O0Y4Mci9jkAMb05WR+PrpuQ59vbLMG5b9KQI=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/prometheus_varnish_exporter \
+      --prefix PATH : "${varnish}/bin"
+  '';
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) varnish; };
+
+  meta = {
+    homepage = "https://github.com/jonnenauha/prometheus_varnish_exporter";
+    description = "Varnish exporter for Prometheus";
+    mainProgram = "prometheus_varnish_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ MostAwesomeDude ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/varnish-exporter.nix b/pkgs/servers/monitoring/prometheus/varnish-exporter.nix
deleted file mode 100644
index 772069ddeb06..000000000000
--- a/pkgs/servers/monitoring/prometheus/varnish-exporter.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  varnish,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "prometheus_varnish_exporter";
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "jonnenauha";
-    repo = "prometheus_varnish_exporter";
-    rev = version;
-    hash = "sha256-1sUzKLNkLP/eX0wYSestMAJpjAmX1iimjYoFYb6Mgpc=";
-  };
-
-  vendorHash = "sha256-P2fR0U2O0Y4Mci9jkAMb05WR+PrpuQ59vbLMG5b9KQI=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/prometheus_varnish_exporter \
-      --prefix PATH : "${varnish}/bin"
-  '';
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) varnish; };
-
-  meta = {
-    homepage = "https://github.com/jonnenauha/prometheus_varnish_exporter";
-    description = "Varnish exporter for Prometheus";
-    mainProgram = "prometheus_varnish_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ MostAwesomeDude ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5d21d92b4c09..c207ee3b8690 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-varnish-exporter = callPackage ../servers/monitoring/prometheus/varnish-exporter.nix { };
   prometheus-wireguard-exporter =
     callPackage ../servers/monitoring/prometheus/wireguard-exporter.nix
       {
