From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] prometheus-tuya-smartplug-exporter: init at 1.0.4
Date: Mon, 29 Jun 2026 12:52:08 +0000
Message-ID: <536646.patch.1d2f1b683f05@nixpkgs.nixlore.dev>
In-Reply-To: <536646@nixpkgs.nixlore.dev>
References: <536646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536646/commits/1d2f1b683f05d6e3634cb9200ba81c1cb82b5500
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix b/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
new file mode 100644
index 000000000000..764df2a8dfe7
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-netzservice-swka-exporter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+
+let
+  version = "0.0.1";
+  src = fetchFromGitea {
+    domain = "git.project-insanity.org";
+    owner = "onny";
+    repo = "netzservice-swka-exporter";
+    # rev = "v${version}";
+    rev = "9297b7bb7e08f0bf66a94ef0ce9c0eb1a8e4c29b";
+    hash = "sha256-FVoPSY5emWU//0hSkAvMbhK1IUB9H44XcpMN8NVmcNw=";
+  };
+in
+buildGoModule {
+  pname = "prometheus-netzservice-swka-exporter";
+  vendorHash = "sha256-IDFdB86/pL3TiHjRdk/4+PR9XbV0/8EApAHU071DfRI=";
+  inherit src version;
+
+  ldflags = [
+    "-X github.com/prometheus/common/version.Version=${version}"
+    "-X github.com/prometheus/common/version.Revision=${src.rev}"
+    "-X github.com/prometheus/common/version.Branch=unknown"
+  ];
+
+  meta = {
+    description = "Prometheus exporter for Netzservice-SWKA customer accounts";
+    homepage = "https://git.project-insanity.org/onny/netzservice-swka-exporter";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ onny ];
+    mainProgram = "netzservice-swka-exporter";
+  };
+}
