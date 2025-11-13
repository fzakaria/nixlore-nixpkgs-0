From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] prometheus-alertmanager: Migrate to by-name
Date: Thu, 13 Nov 2025 18:14:46 +0000
Message-ID: <461323.patch.fc317efeeac9@nixpkgs.nixlore.dev>
In-Reply-To: <461323@nixpkgs.nixlore.dev>
References: <461323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461323/commits/fc317efeeac928923844aa557b9179828c6371c5
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pr/prometheus-alertmanager/package.nix    | 64 +++++++++++++++++++
 .../monitoring/prometheus/alertmanager.nix    | 64 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 64 insertions(+), 65 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-alertmanager/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/alertmanager.nix

diff --git a/pkgs/by-name/pr/prometheus-alertmanager/package.nix b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
new file mode 100644
index 000000000000..651706399c79
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-alertmanager/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  go,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "alertmanager";
+  version = "0.29.0";
+
+  src = fetchFromGitHub {
+    owner = "prometheus";
+    repo = "alertmanager";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2uP4JCbQEe7/en5sBq/k73kqK6YVmuLvfiUy1fqPitw=";
+  };
+
+  vendorHash = "sha256-bN1iV2JrrjwiiIXr5lp389HvEoQGteJQD94cug0/048=";
+
+  subPackages = [
+    "cmd/alertmanager"
+    "cmd/amtool"
+  ];
+
+  ldflags =
+    let
+      t = "github.com/prometheus/common/version";
+    in
+    [
+      "-X ${t}.Version=${finalAttrs.version}"
+      "-X ${t}.Revision=unknown"
+      "-X ${t}.Branch=unknown"
+      "-X ${t}.BuildUser=nix@nixpkgs"
+      "-X ${t}.BuildDate=unknown"
+      "-X ${t}.GoVersion=${lib.getVersion go}"
+    ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    $out/bin/amtool --completion-script-bash > amtool.bash
+    installShellCompletion amtool.bash
+    $out/bin/amtool --completion-script-zsh > amtool.zsh
+    installShellCompletion amtool.zsh
+  '';
+
+  passthru.tests = { inherit (nixosTests.prometheus) alertmanager; };
+
+  meta = with lib; {
+    description = "Alert dispatcher for the Prometheus monitoring system";
+    homepage = "https://github.com/prometheus/alertmanager";
+    changelog = "https://github.com/prometheus/alertmanager/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [
+      benley
+      fpletz
+      globin
+      Frostman
+    ];
+  };
+})
diff --git a/pkgs/servers/monitoring/prometheus/alertmanager.nix b/pkgs/servers/monitoring/prometheus/alertmanager.nix
deleted file mode 100644
index 651706399c79..000000000000
--- a/pkgs/servers/monitoring/prometheus/alertmanager.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  lib,
-  go,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nixosTests,
-}:
-
-buildGoModule (finalAttrs: {
-  pname = "alertmanager";
-  version = "0.29.0";
-
-  src = fetchFromGitHub {
-    owner = "prometheus";
-    repo = "alertmanager";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2uP4JCbQEe7/en5sBq/k73kqK6YVmuLvfiUy1fqPitw=";
-  };
-
-  vendorHash = "sha256-bN1iV2JrrjwiiIXr5lp389HvEoQGteJQD94cug0/048=";
-
-  subPackages = [
-    "cmd/alertmanager"
-    "cmd/amtool"
-  ];
-
-  ldflags =
-    let
-      t = "github.com/prometheus/common/version";
-    in
-    [
-      "-X ${t}.Version=${finalAttrs.version}"
-      "-X ${t}.Revision=unknown"
-      "-X ${t}.Branch=unknown"
-      "-X ${t}.BuildUser=nix@nixpkgs"
-      "-X ${t}.BuildDate=unknown"
-      "-X ${t}.GoVersion=${lib.getVersion go}"
-    ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    $out/bin/amtool --completion-script-bash > amtool.bash
-    installShellCompletion amtool.bash
-    $out/bin/amtool --completion-script-zsh > amtool.zsh
-    installShellCompletion amtool.zsh
-  '';
-
-  passthru.tests = { inherit (nixosTests.prometheus) alertmanager; };
-
-  meta = with lib; {
-    description = "Alert dispatcher for the Prometheus monitoring system";
-    homepage = "https://github.com/prometheus/alertmanager";
-    changelog = "https://github.com/prometheus/alertmanager/blob/v${finalAttrs.version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
-      benley
-      fpletz
-      globin
-      Frostman
-    ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cf76772b6b0..3689dcff2953 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9528,7 +9528,6 @@ with pkgs;
   postgrest = haskellPackages.postgrest.bin;
 
   prom2json = callPackage ../servers/monitoring/prometheus/prom2json.nix { };
-  prometheus-alertmanager = callPackage ../servers/monitoring/prometheus/alertmanager.nix { };
   prometheus-apcupsd-exporter = callPackage ../servers/monitoring/prometheus/apcupsd-exporter.nix { };
   prometheus-artifactory-exporter =
     callPackage ../servers/monitoring/prometheus/artifactory-exporter.nix
