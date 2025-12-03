From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] fastcom-exporter: init module at 1.3.3
Date: Wed, 03 Dec 2025 02:09:12 +0000
Message-ID: <467350.patch.f2d4f6fde46b@nixpkgs.nixlore.dev>
In-Reply-To: <467350@nixpkgs.nixlore.dev>
References: <467350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467350/commits/f2d4f6fde46b0e22cfc7ccf928db548248716af7
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds new package `prometheus-fastcom-exporter` that exports Fast.com speedtest results as Prometheus metrics
---
 .../prometheus-fastcom-exporter/package.nix   | 40 +++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-fastcom-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-fastcom-exporter/package.nix b/pkgs/by-name/pr/prometheus-fastcom-exporter/package.nix
new file mode 100644
index 000000000000..aa2800b142df
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-fastcom-exporter/package.nix
@@ -0,0 +1,40 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+  nixosTests,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-fastcom-exporter";
+  version = "1.3.3";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "caarlos0";
+    repo = "fastcom-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fWHEAhdkNGGPvUybanaaUJu4vZ2iwIgOcoU8iHRTrI4=";
+  };
+
+  vendorHash = "sha256-B7Wc1htpXN7yRoKTEEWvfH8QST52ZfgHLBZPfBSTsD0=";
+
+  passthru.tests = { inherit (nixosTests.prometheus-exporters) fastcom; };
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.builtBy=nixpkgs"
+    "-X main.commit=unknown"
+    "-X main.date=unknown"
+    "-X main.version=${finalAttrs.version}"
+  ];
+
+  meta = {
+    homepage = "https://github.com/caarlos0/fastcom-exporter";
+    description = "Exports Fast.com speedtest results as prometheus metrics";
+    mainProgram = "fastcom-exporter";
+    maintainers = with lib.maintainers; [ emaiax ];
+    license = lib.licenses.asl20;
+  };
+})
