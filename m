From: "xiaodong.jia" <xiaodong.jia@bytedance.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prometheus-siebenmann-zfs-exporter: init at unstable-2022-08-17
Date: Tue, 28 Apr 2026 13:40:29 +0000
Message-ID: <514423.patch.33b3eddb2ed3@nixpkgs.nixlore.dev>
In-Reply-To: <514423@nixpkgs.nixlore.dev>
References: <514423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514423/commits/33b3eddb2ed3e9705e1d869b2babfd51f497c341
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Siebenmann/cks-upstream variant of the ZFS Prometheus exporter.
This variant exposes different flags (--listen-addr, --depth, --fullpath)
and defaults to port 9700 instead of 9134.
---
 .../package.nix                               | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix

diff --git a/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix b/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix
new file mode 100644
index 000000000000..360e25b16e4e
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-siebenmann-zfs-exporter/package.nix
@@ -0,0 +1,28 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitHub,
+}:
+
+buildGoModule {
+  __structuredAttrs = true;
+  pname = "prometheus-siebenmann-zfs-exporter";
+  version = "unstable-2022-08-17";
+
+  src = fetchFromGitHub {
+    owner = "siebenmann";
+    repo = "zfs_exporter";
+    rev = "c5f18cb0d470c24dbd2c12553a87d0aca3ddc50b";
+    hash = "sha256-FBFjzsoRiU48616CsxkP2lVSGO3qgLYBjOrtROzhgSY=";
+  };
+
+  vendorHash = "sha256-YjEK/nKqoMch0UygoCkk8mAclRFhsjodFVHhN49zeW4=";
+
+  meta = {
+    description = "ZFS Exporter for the Prometheus monitoring system (Siebenmann/cks-upstream variant)";
+    mainProgram = "zfs_exporter";
+    homepage = "https://github.com/siebenmann/zfs_exporter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ podocarp ];
+  };
+}
