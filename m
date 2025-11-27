From: "Aos Dabbagh" <25783780+aos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdatagen: init at v0.135.0
Date: Thu, 27 Nov 2025 00:41:36 +0000
Message-ID: <465442.patch.2c81ba0dea73@nixpkgs.nixlore.dev>
In-Reply-To: <465442@nixpkgs.nixlore.dev>
References: <465442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465442/commits/2c81ba0dea734d765a9f845aa59cd822eb4f2c6e
X-GitHub-Login: aos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [mdatagen](https://github.com/open-telemetry/opentelemetry-collector/tree/main/cmd/mdatagen). This is used when building custom Opentelemetry collectors to generate boilerplate metrics code for the receiver.

There's already some precedence for this from
[builder.nix](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/pkgs/tools/misc/opentelemetry-collector/builder.nix) so I chose to add this package as well.
---
 .../misc/opentelemetry-collector/mdatagen.nix | 42 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/tools/misc/opentelemetry-collector/mdatagen.nix

diff --git a/pkgs/tools/misc/opentelemetry-collector/mdatagen.nix b/pkgs/tools/misc/opentelemetry-collector/mdatagen.nix
new file mode 100644
index 000000000000..c67f6b76a025
--- /dev/null
+++ b/pkgs/tools/misc/opentelemetry-collector/mdatagen.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+buildGoModule rec {
+  pname = "mdatagen";
+  # Also update `pkgs/tools/misc/opentelemetry-collector/releases.nix`
+  # whenever that version changes.
+  version = "0.135.0";
+
+  src = fetchFromGitHub {
+    owner = "open-telemetry";
+    repo = "opentelemetry-collector";
+    rev = "cmd/mdatagen/v${version}";
+    hash = "sha256-ntRWAYbVbtZBqewXx4+YCZspRr+wSE2iGgmH8PEfj5o=";
+  };
+
+  sourceRoot = "${src.name}/cmd/mdatagen";
+  vendorHash = "sha256-YQNvvE9p4LVarU9ybKNcxQz20+K/Fur0V+meCtd7Xu8=";
+
+  env.CGO_ENABLED = 0;
+  ldflags = [
+    "-s"
+    "-w"
+    "-X go.opentelemetry.io/collector/cmd/mdatagen/internal.version=${version}"
+  ];
+
+  # Some tests download new dependencies for a modified go.mod. Nix doesn't allow network access so skipping.
+  checkFlags = [
+    "-skip TestValidateMetricDuplicates"
+  ];
+
+  meta = {
+    description = "OpenTelemetry Collector";
+    homepage = "https://github.com/open-telemetry/opentelemetry-collector.git";
+    changelog = "https://github.com/open-telemetry/opentelemetry-collector/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ aos ];
+    mainProgram = "mdatagen";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2c1113a806bc..14129683f2e3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3597,6 +3597,7 @@ with pkgs;
   opentelemetry-collector-releases =
     callPackage ../tools/misc/opentelemetry-collector/releases.nix
       { };
+  mdatagen = callPackage ../tools/misc/opentelemetry-collector/mdatagen.nix { };
 
   openvswitch-dpdk = callPackage ../by-name/op/openvswitch/package.nix { withDPDK = true; };
 
