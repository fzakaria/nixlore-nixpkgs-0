From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/68] prometheus-ipmi-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:06 +0000
Message-ID: <491874.patch.7167274ca197@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/7167274ca1973649a76fdbd416945e772f655961
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-ipmi-exporter/package.nix   | 49 +++++++++++++++++++
 .../monitoring/prometheus/ipmi-exporter.nix   | 49 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 49 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/ipmi-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix b/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
new file mode 100644
index 000000000000..eeb8a2448e55
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-ipmi-exporter/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  makeWrapper,
+  freeipmi,
+}:
+
+buildGoModule rec {
+  pname = "ipmi_exporter";
+  version = "1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "prometheus-community";
+    repo = "ipmi_exporter";
+    rev = "v${version}";
+    hash = "sha256-U4vkOKxHKJyfsngn2JqZncq71BohBnGM7Z1hA79YhKA=";
+  };
+
+  vendorHash = "sha256-8ebarbsaHiufPEghgOlaRMouGdI1c1Yo8pjqG2bPdK8=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postInstall = ''
+    wrapProgram $out/bin/ipmi_exporter --prefix PATH : ${lib.makeBinPath [ freeipmi ]}
+  '';
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipmi; };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=0000000"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
+    "-X github.com/prometheus/common/version.BuildDate=unknown"
+  ];
+
+  meta = {
+    description = "IPMI exporter for Prometheus";
+    mainProgram = "ipmi_exporter";
+    homepage = "https://github.com/prometheus-community/ipmi_exporter";
+    changelog = "https://github.com/prometheus-community/ipmi_exporter/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ snaar ];
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix b/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix
deleted file mode 100644
index eeb8a2448e55..000000000000
--- a/pkgs/servers/monitoring/prometheus/ipmi-exporter.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-  makeWrapper,
-  freeipmi,
-}:
-
-buildGoModule rec {
-  pname = "ipmi_exporter";
-  version = "1.10.1";
-
-  src = fetchFromGitHub {
-    owner = "prometheus-community";
-    repo = "ipmi_exporter";
-    rev = "v${version}";
-    hash = "sha256-U4vkOKxHKJyfsngn2JqZncq71BohBnGM7Z1hA79YhKA=";
-  };
-
-  vendorHash = "sha256-8ebarbsaHiufPEghgOlaRMouGdI1c1Yo8pjqG2bPdK8=";
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postInstall = ''
-    wrapProgram $out/bin/ipmi_exporter --prefix PATH : ${lib.makeBinPath [ freeipmi ]}
-  '';
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) ipmi; };
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/prometheus/common/version.Version=${version}"
-    "-X github.com/prometheus/common/version.Revision=0000000"
-    "-X github.com/prometheus/common/version.Branch=unknown"
-    "-X github.com/prometheus/common/version.BuildUser=nix@nixpkgs"
-    "-X github.com/prometheus/common/version.BuildDate=unknown"
-  ];
-
-  meta = {
-    description = "IPMI exporter for Prometheus";
-    mainProgram = "ipmi_exporter";
-    homepage = "https://github.com/prometheus-community/ipmi_exporter";
-    changelog = "https://github.com/prometheus-community/ipmi_exporter/blob/${src.rev}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ snaar ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 00d2942dc1f4..3e4eff775bd8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-ipmi-exporter = callPackage ../servers/monitoring/prometheus/ipmi-exporter.nix { };
   prometheus-jitsi-exporter = callPackage ../servers/monitoring/prometheus/jitsi-exporter.nix { };
   prometheus-jmx-httpserver = callPackage ../servers/monitoring/prometheus/jmx-httpserver.nix { };
   prometheus-json-exporter = callPackage ../servers/monitoring/prometheus/json-exporter.nix { };
