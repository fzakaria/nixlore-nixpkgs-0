From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/68] prometheus-php-fpm-exporter: move to pkgs/by-name
Date: Wed, 18 Feb 2026 21:40:25 +0000
Message-ID: <491874.patch.1cf65e7021fe@nixpkgs.nixlore.dev>
In-Reply-To: <491874@nixpkgs.nixlore.dev>
References: <491874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491874/commits/1cf65e7021fe957f0ecfd4f9b0326a9ecd596a7c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../prometheus-php-fpm-exporter/package.nix   | 63 +++++++++++++++++++
 .../prometheus/php-fpm-exporter.nix           | 63 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 63 insertions(+), 64 deletions(-)
 create mode 100644 pkgs/by-name/pr/prometheus-php-fpm-exporter/package.nix
 delete mode 100644 pkgs/servers/monitoring/prometheus/php-fpm-exporter.nix

diff --git a/pkgs/by-name/pr/prometheus-php-fpm-exporter/package.nix b/pkgs/by-name/pr/prometheus-php-fpm-exporter/package.nix
new file mode 100644
index 000000000000..0c2901f2d1ab
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-php-fpm-exporter/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeWrapper,
+  installShellFiles,
+  getent,
+  nix-update-script,
+  testers,
+  prometheus-php-fpm-exporter,
+}:
+
+buildGoModule rec {
+  pname = "php-fpm_exporter";
+  version = "2.2.0";
+
+  src = fetchFromGitHub {
+    owner = "hipages";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-ggrFnyEdGBoZVh4dHMw+7RUm8nJ1hJXo/fownO3wvzE=";
+  };
+
+  vendorHash = "sha256-OK36tHkBtosdfEWFPYMtlbzCkh5cF35NBWYyJrb9fwg=";
+
+  nativeBuildInputs = [
+    makeWrapper
+    installShellFiles
+  ];
+
+  ldflags = [
+    "-X main.version=${version}"
+  ];
+
+  preFixup = ''
+    wrapProgram "$out/bin/php-fpm_exporter" \
+      --prefix PATH ":" "${lib.makeBinPath [ getent ]}"
+  '';
+
+  postInstall = ''
+    installShellCompletion --cmd php-fpm_exporter \
+      --bash <($out/bin/php-fpm_exporter completion bash) \
+      --fish <($out/bin/php-fpm_exporter completion fish) \
+      --zsh <($out/bin/php-fpm_exporter completion zsh)
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = testers.testVersion {
+      inherit version;
+      package = prometheus-php-fpm-exporter;
+      command = "php-fpm_exporter version";
+    };
+  };
+
+  meta = {
+    homepage = "https://github.com/hipages/php-fpm_exporter";
+    description = "Prometheus exporter for PHP-FPM";
+    license = lib.licenses.asl20;
+    maintainers = [ ];
+    mainProgram = "php-fpm_exporter";
+  };
+}
diff --git a/pkgs/servers/monitoring/prometheus/php-fpm-exporter.nix b/pkgs/servers/monitoring/prometheus/php-fpm-exporter.nix
deleted file mode 100644
index 0c2901f2d1ab..000000000000
--- a/pkgs/servers/monitoring/prometheus/php-fpm-exporter.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
-  installShellFiles,
-  getent,
-  nix-update-script,
-  testers,
-  prometheus-php-fpm-exporter,
-}:
-
-buildGoModule rec {
-  pname = "php-fpm_exporter";
-  version = "2.2.0";
-
-  src = fetchFromGitHub {
-    owner = "hipages";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-ggrFnyEdGBoZVh4dHMw+7RUm8nJ1hJXo/fownO3wvzE=";
-  };
-
-  vendorHash = "sha256-OK36tHkBtosdfEWFPYMtlbzCkh5cF35NBWYyJrb9fwg=";
-
-  nativeBuildInputs = [
-    makeWrapper
-    installShellFiles
-  ];
-
-  ldflags = [
-    "-X main.version=${version}"
-  ];
-
-  preFixup = ''
-    wrapProgram "$out/bin/php-fpm_exporter" \
-      --prefix PATH ":" "${lib.makeBinPath [ getent ]}"
-  '';
-
-  postInstall = ''
-    installShellCompletion --cmd php-fpm_exporter \
-      --bash <($out/bin/php-fpm_exporter completion bash) \
-      --fish <($out/bin/php-fpm_exporter completion fish) \
-      --zsh <($out/bin/php-fpm_exporter completion zsh)
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-    tests = testers.testVersion {
-      inherit version;
-      package = prometheus-php-fpm-exporter;
-      command = "php-fpm_exporter version";
-    };
-  };
-
-  meta = {
-    homepage = "https://github.com/hipages/php-fpm_exporter";
-    description = "Prometheus exporter for PHP-FPM";
-    license = lib.licenses.asl20;
-    maintainers = [ ];
-    mainProgram = "php-fpm_exporter";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eb47ef3d4ee..d7010b1d6a45 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8524,7 +8524,6 @@ with pkgs;
   postgres-websockets = haskellPackages.postgres-websockets.bin;
   postgrest = haskellPackages.postgrest.bin;
 
-  prometheus-php-fpm-exporter = callPackage ../servers/monitoring/prometheus/php-fpm-exporter.nix { };
   prometheus-pihole-exporter = callPackage ../servers/monitoring/prometheus/pihole-exporter.nix { };
   prometheus-ping-exporter = callPackage ../servers/monitoring/prometheus/ping-exporter.nix { };
   prometheus-postfix-exporter = callPackage ../servers/monitoring/prometheus/postfix-exporter.nix { };
