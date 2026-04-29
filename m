From: "xiaodong.jia" <xiaodong.jia@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] prometheus-speedtest-exporter: init at 0.0.5
Date: Wed, 29 Apr 2026 02:58:35 +0000
Message-ID: <514624.patch.c7f825c0fbb6@nixpkgs.nixlore.dev>
In-Reply-To: <514624@nixpkgs.nixlore.dev>
References: <514624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514624/commits/c7f825c0fbb6ba2c4889af1130ca6b135026e157
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the danopstech speedtest Prometheus exporter (podocarp fork with
-listen-address support). https://github.com/danopstech/speedtest_exporter
---
 .../prometheus-speedtest-exporter/package.nix | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
new file mode 100644
index 000000000000..ab80dae916ee
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-speedtest-exporter/package.nix
@@ -0,0 +1,28 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  __structuredAttrs = true;
+  pname = "prometheus-speedtest-exporter";
+  version = "0.0.5-unstable-2026-04-29";
+
+  src = fetchFromGitHub {
+    owner = "podocarp";
+    repo = "speedtest_exporter";
+    rev = "e82be2ecb5d0cbcd5a6a21909afed6991b5d7e00";
+    hash = "sha256-7uy1rVll7YzM9WeQQKKSiI4nblIPADD6h/5z/diCH4E=";
+  };
+
+  vendorHash = "sha256-w113vWnXM4h3zckmj39Qx/oZFaH9Mq0xUSqNxopdQO0=";
+
+  meta = {
+    description = "Speedtest.net Exporter for the Prometheus monitoring system";
+    mainProgram = "speedtest_exporter";
+    homepage = "https://github.com/danopstech/speedtest_exporter";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ ];
+  };
+}
