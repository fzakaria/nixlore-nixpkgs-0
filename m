From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-tailscale-exporter: init at 0.2.5
Date: Fri, 17 Oct 2025 23:49:31 +0000
Message-ID: <453075.patch.5a4698d5c787@nixpkgs.nixlore.dev>
In-Reply-To: <453075@nixpkgs.nixlore.dev>
References: <453075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453075/commits/5a4698d5c7875f9afcfc0ee6627ef96142f2e0f5
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduce a new package for monitoring a Tailscale
Tailnet with Prometheus.

Signed-off-by: squat <lserven@gmail.com>
---
 .../prometheus-tailscale-exporter/package.nix | 53 +++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
new file mode 100644
index 000000000000..742986d6f284
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-tailscale-exporter/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "tailscale-exporter";
+  version = "0.2.5";
+
+  src = fetchFromGitHub {
+    owner = "adinhodovic";
+    repo = "tailscale-exporter";
+    tag = version;
+    hash = "sha256-6iQtGfQsXVmwFaSA7B1AG+kbtSyKVWFbEld1lMb0DnE=";
+  };
+
+  vendorHash = "sha256-Nbx6LyGGhdgI4oEtbyqhJ2H1lY6BfSL/ROH/Dh4UOk0=";
+
+  subPackages = [
+    "cmd/tailscale-exporter"
+    "collector"
+  ];
+
+  env.CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  passthru.tests = {
+    inherit (nixosTests.prometheus-exporters) tailscale;
+  };
+
+  meta = {
+    description = "Tailscale Tailnet metric exporter for Prometheus";
+    homepage = "https://github.com/adinhodovic/tailscale-exporter";
+    changelog = "https://github.com/adinhodovic/tailscale-exporter/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      squat
+    ];
+    mainProgram = "tailscale-exporter";
+  };
+}
