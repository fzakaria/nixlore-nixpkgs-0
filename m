From: "Ryan Housand" <rhousand@tryondirect.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-snowflake-exporter: init at 0-unstable-2026-07-02
Date: Fri, 07 Aug 2026 15:00:24 +0000
Message-ID: <550203.patch.c82d6c12d815@nixpkgs.nixlore.dev>
In-Reply-To: <550203@nixpkgs.nixlore.dev>
References: <550203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550203/commits/c82d6c12d815f6e4cb756abb90ac2f9938085cb5
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 4.8)
---
 .../prometheus-snowflake-exporter/package.nix | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
new file mode 100644
index 000000000000..85f2e0152755
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-snowflake-exporter/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-snowflake-exporter";
+  # No tagged release upstream (only a moving `latest` tag), so pin the commit and
+  # use nixpkgs' unstable versioning. Bump the date + rev on update.
+  version = "0-unstable-2026-07-02";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "grafana";
+    repo = "snowflake-prometheus-exporter";
+    rev = "d9447d3401aa81b26c091775606c502bf8e2d7cd";
+    hash = "sha256-3yaZ2kk2k5ivUNgRNazYjA38zY4dvsTOrkvftQpCW5A=";
+  };
+
+  vendorHash = "sha256-HvlZ5g1LqAoXuFuidmHCMTeFfivqUR2ryAh0hQayxnc=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X github.com/prometheus/common/version.Branch=master"
+    "-X github.com/prometheus/common/version.BuildUser=nixbld@nixpkgs"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Prometheus exporter for Snowflake metrics";
+    homepage = "https://github.com/grafana/snowflake-prometheus-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ rhousand ];
+    mainProgram = "snowflake-exporter";
+  };
+})
