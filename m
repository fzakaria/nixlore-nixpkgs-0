From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-storagebox-exporter: Init at 0-unstable-2025-07-28
Date: Fri, 26 Sep 2025 16:07:12 +0000
Message-ID: <446387.patch.ee18acafa820@nixpkgs.nixlore.dev>
In-Reply-To: <446387@nixpkgs.nixlore.dev>
References: <446387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446387/commits/ee18acafa820645b82b300582af9df92497fd260
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../package.nix                               | 29 +++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix b/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix
new file mode 100644
index 000000000000..9a4dbd6d1a46
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-storagebox-exporter/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  pname = "prometheus-storagebox-exporter";
+  version = "0-unstable-2025-07-28";
+
+  src = fetchFromGitHub {
+    owner = "fleaz";
+    repo = "prometheus-storagebox-exporter";
+    hash = "sha256-HGUAvoLIVXwZT/CJ1yj9H6ClNRwiJ8rjjluAQ6GdBME=";
+    rev = "e03cfd5f60f7847b74de2f6f47690bc03b7c157a";
+  };
+
+  vendorHash = "sha256-w2S8LWQyDLnUba7+YnTk7GhRXR/agbF5GFIeOPk8w64=";
+
+  meta = {
+    description = "Prometheus exporter for Hetzner storage boxes";
+    homepage = "https://github.com/fleaz/prometheus-storage-exporter";
+    license = lib.licenses.mit;
+    mainProgram = "prometheus-storagebox-exporter";
+    maintainers = with lib.maintainers; [
+      erethon
+    ];
+  };
+}
