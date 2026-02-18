From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/68] prometheus-mail-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:15 +0000
Message-ID: <491874.patch.26a75230311b@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/26a75230311b09fd4c0833cb2fa8c12d17bdca49
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../pr/prometheus-mail-exporter/package.nix   | 41 +++++++++++++++++++
 .../monitoring/prometheus/mail-exporter.nix   | 41 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 41 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-mail-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/mail-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-mail-exporter/package.nix b/pkgs/by-name/pr/prometheus-mail-exporter/package.nix
new file mode 100644
index 000000000000..b8eeae914096
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-mail-exporter/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  nixosTests,
+}:
+
+buildGoModule {
+  pname = "mailexporter";
+  version = "2020-07-16";
+
+  src = fetchFromGitHub {
+    owner = "cherti";
+    repo = "mailexporter";
+    rev = "f5a552c736ac40ccdc0110d2e9a71619c1cd6862";
+    hash = "sha256-P7LZi2iXZJaY5AEJBeAVszq/DN9SFxNfeQaflnF6+ng=";
+  };
+
+  vendorHash = "sha256-QOOf00uCdC8fl7V/+Q8X90yQ7xc0Tb6M9dXisdGEisM=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage $src/man/mailexporter.1
+    installManPage $src/man/mailexporter.conf.5
+  '';
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) mail; };
+
+  meta = {
+    description = "Export Prometheus-style metrics about mail server functionality";
+    mainProgram = "mailexporter";
+    homepage = "https://github.com/cherti/mailexporter";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [
+      globin
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/mail-exporter.nix b/pkgs/servers/monitoring/prometheus/mail-exporter.nix
deleted file mode 100644
index b8eeae914096..000000000000
--- a/pkgs/servers/monitoring/prometheus/mail-exporter.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  nixosTests,
-}:
-
-buildGoModule {
-  pname = "mailexporter";
-  version = "2020-07-16";
-
-  src = fetchFromGitHub {
-    owner = "cherti";
-    repo = "mailexporter";
-    rev = "f5a552c736ac40ccdc0110d2e9a71619c1cd6862";
-    hash = "sha256-P7LZi2iXZJaY5AEJBeAVszq/DN9SFxNfeQaflnF6+ng=";
-  };
-
-  vendorHash = "sha256-QOOf00uCdC8fl7V/+Q8X90yQ7xc0Tb6M9dXisdGEisM=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installManPage $src/man/mailexporter.1
-    installManPage $src/man/mailexporter.conf.5
-  '';
-
-  passthru.tests = { inherit (nixosTests.prometheus-exporters) mail; };
-
-  meta = {
-    description = "Export Prometheus-style metrics about mail server functionality";
-    mainProgram = "mailexporter";
-    homepage = "https://github.com/cherti/mailexporter";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [
-      globin
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1ddea64b329c..1ec25c49267d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-mail-exporter = callPackage ../servers/monitoring/prometheus/mail-exporter.nix { };
   prometheus-mikrotik-exporter =
     callPackage ../servers/monitoring/prometheus/mikrotik-exporter.nix
       { };
