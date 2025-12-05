From: "Eduardo Maia" <emaiax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] speedtest-ookla-exporter: init at 1.1.4
Date: Fri, 05 Dec 2025 03:03:22 +0000
Message-ID: <467982.patch.efc2fc0e4d3a@nixpkgs.nixlore.dev>
In-Reply-To: <467982@nixpkgs.nixlore.dev>
References: <467982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467982/commits/efc2fc0e4d3aa41fbffeb8934e8257ca44be3674
X-GitHub-Login: emaiax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reintroduces `speedtest-exporter` (upstream caarlos0/speedtest-exporter) as `speedtest-ookla-exporter`, enabling Prometheus metrics export for Ookla speedtests (runtime dependency). Named with the `ookla` qualifier to avoid colliding with the unrelated `speedtest_exporter` (podocarp) already in nixpkgs.
---
 .../package.nix                               | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix
new file mode 100644
index 000000000000..f1ec901d60fa
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-speedtest-ookla-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+buildGoModule (finalAttrs: {
+  pname = "speedtest-ookla-exporter";
+  version = "1.1.4";
+
+  src = fetchFromGitHub {
+    owner = "caarlos0";
+    repo = "speedtest-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LKQVmGnKbznHHFZpa/SaqeMuCGUblnuYkZcsreq4f04=";
+  };
+  vendorHash = "sha256-KshKcOZOIrvjJ1vW/zuKo7yhrC4BGWial+AoYNXADGk=";
+
+  __structuredAttrs = true;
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
+    homepage = "https://github.com/caarlos0/speedtest-exporter";
+    description = "Exports speedtests as prometheus metrics";
+    mainProgram = "speedtest-exporter";
+    maintainers = with lib.maintainers; [ emaiax ];
+    license = lib.licenses.asl20;
+  };
+})
