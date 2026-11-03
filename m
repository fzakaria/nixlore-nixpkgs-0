From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-paperless-exporter: init at 0.0.10
Date: Tue, 03 Nov 2026 00:01:40 +0000
Message-ID: <582477.patch.2b1a5578ea67@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477/commits/2b1a5578ea670d26ec83b28354619e436d9893dd
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: oh-my-pi (Claude Opus 5.5, GPT-6.1)
---
 .../prometheus-paperless-exporter/package.nix | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-paperless-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix b/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix
new file mode 100644
index 000000000000..1160b42f122a
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-paperless-exporter/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "prometheus-paperless-exporter";
+  version = "0.0.10";
+
+  src = fetchFromGitHub {
+    owner = "hansmi";
+    repo = "prometheus-paperless-exporter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lkbys21Cg2PKD7IvkC+6ZXMJrfsN4vzCA3s3/9up7Ao=";
+  };
+
+  vendorHash = "sha256-tcDvjvh8ZwxRfTD8/rZwNanIxqN7UMFd2p6F3Yid4iM=";
+
+  __structuredAttrs = true;
+  __darwinAllowLocalNetworking = true;
+
+  ldflags = [
+    "-X github.com/prometheus/common/version.Version=${finalAttrs.version}"
+    "-X github.com/prometheus/common/version.Revision=${finalAttrs.src.tag}"
+    "-X github.com/prometheus/common/version.Branch=${finalAttrs.src.tag}"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Prometheus exporter for Paperless-ngx";
+    homepage = "https://github.com/hansmi/prometheus-paperless-exporter";
+    changelog = "https://github.com/hansmi/prometheus-paperless-exporter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ shgew ];
+    mainProgram = "prometheus-paperless-exporter";
+    platforms = lib.platforms.unix;
+  };
+})
