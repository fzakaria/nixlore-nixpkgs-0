From: "Alexis Williams" <alexis@typedr.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-qbittorrent-exporter: init at 1.12.1
Date: Thu, 04 Sep 2025 02:01:26 +0000
Message-ID: <440033.patch.2f6877f8ea8d@nixpkgs.nixlore.dev>
In-Reply-To: <440033@nixpkgs.nixlore.dev>
References: <440033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440033/commits/2f6877f8ea8d9a81978ec5509f234adb00995204
X-GitHub-Login: typedrat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 39 +++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
new file mode 100644
index 000000000000..f3ddde0e40e4
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-qbittorrent-exporter/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "prometheus-qbittorrent-exporter";
+  version = "1.12.1";
+
+  src = fetchFromGitHub {
+    owner = "martabal";
+    repo = "qbittorrent-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9J4nGG52M7SSeXigLBJK/dqXRvSpPqOGRJ8BQx7+1eU=";
+  };
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  vendorHash = "sha256-jJmhRnjioeTq9Uol0lYLChPi4O1D9JnGqN7q1XK36yE=";
+
+  ldflags = [
+    "-s"
+    "-X 'qbit-exp/app.version=v${finalAttrs.version}'"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prometheus exporter for qBittorrent";
+    homepage = "https://github.com/martabal/qbittorrent-exporter";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      typedrat
+      undefined-landmark
+    ];
+    mainProgram = "qbit-exp";
+  };
+})
