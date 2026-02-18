From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/68] prometheus-script-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:37 +0000
Message-ID: <491874.patch.a3b1c0f3399a@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/a3b1c0f3399a98ed34870dbac2f997db902ba04e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-script-exporter/package.nix | 41 +++++++++++++++++++
 .../monitoring/prometheus/script-exporter.nix | 41 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-script-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/script-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-script-exporter/package.nix b/pkgs/by-name/pr/prometheus-script-exporter/package.nix
new file mode 100644
index 000000000000..32bef1268ee7
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-script-exporter/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+buildGoModule rec {
+  subPackages = [ "cmd" ];
+  postInstall = ''
+    mv $out/bin/cmd $out/bin/script_exporter
+  '';
+
+  pname = "script_exporter";
+  version = "3.2.0";
+
+  src = fetchFromGitHub {
+    owner = "ricoberger";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-TanhxXQYiMVkY89TfuzlHNrExe0u6FCPUlmuLgCN1RQ=";
+  };
+
+  postPatch = ''
+    # Patch out failing test assertion in handler_test.go
+    # Insert t.Skip at the start of TestHandler to skip it cleanly
+    sed -i '/func TestHandler/a\\    t.Skip("skipped in Nix build")' prober/handler_test.go
+  '';
+
+  vendorHash = "sha256-g7Sd8rMqxFTNi3XsO05gyQ1d1icENx9FZthnGC2qQbM=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) script; };
+
+  meta = {
+    description = "Shell script prometheus exporter";
+    mainProgram = "script_exporter";
+    homepage = "https://github.com/ricoberger/script_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Flakebi ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/script-exporter.nix b/pkgs/servers/monitoring/prometheus/script-exporter.nix
deleted file mode 100644
index 32bef1268ee7..000000000000
--- a/pkgs/servers/monitoring/prometheus/script-exporter.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-buildGoModule rec {
-  subPackages = [ "cmd" ];
-  postInstall = ''
-    mv $out/bin/cmd $out/bin/script_exporter
-  '';
-
-  pname = "script_exporter";
-  version = "3.2.0";
-
-  src = fetchFromGitHub {
-    owner = "ricoberger";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-TanhxXQYiMVkY89TfuzlHNrExe0u6FCPUlmuLgCN1RQ=";
-  };
-
-  postPatch = ''
-    # Patch out failing test assertion in handler_test.go
-    # Insert t.Skip at the start of TestHandler to skip it cleanly
-    sed -i '/func TestHandler/a\\    t.Skip("skipped in Nix build")' prober/handler_test.go
-  '';
-
-  vendorHash = "sha256-g7Sd8rMqxFTNi3XsO05gyQ1d1icENx9FZthnGC2qQbM=";
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) script; };
-
-  meta = {
-    description = "Shell script prometheus exporter";
-    mainProgram = "script_exporter";
-    homepage = "https://github.com/ricoberger/script_exporter";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ Flakebi ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7624245c6924..9a9a1bdc1c6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-script-exporter = callPackage ../servers/monitoring/prometheus/script-exporter.nix { };
   prometheus-shelly-exporter = callPackage ../servers/monitoring/prometheus/shelly-exporter.nix { };
   prometheus-smokeping-prober = callPackage ../servers/monitoring/prometheus/smokeping-prober.nix { };
   prometheus-snmp-exporter = callPackage ../servers/monitoring/prometheus/snmp-exporter.nix { };
