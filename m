From: "Vincent Haupert" <vincent.haupert@yaxi.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemd-credsubst: init at 0.1.0
Date: Mon, 27 Oct 2025 15:40:26 +0000
Message-ID: <456232.patch.5d4760c8bb8f@nixpkgs.nixlore.dev>
In-Reply-To: <456232@nixpkgs.nixlore.dev>
References: <456232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456232/commits/5d4760c8bb8f3a0eb5dc95c54da6455b630c5b7d
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemd-credsubst/package.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/by-name/sy/systemd-credsubst/package.nix

diff --git a/pkgs/by-name/sy/systemd-credsubst/package.nix b/pkgs/by-name/sy/systemd-credsubst/package.nix
new file mode 100644
index 000000000000..864a5bf9a72a
--- /dev/null
+++ b/pkgs/by-name/sy/systemd-credsubst/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+}:
+rustPlatform.buildRustPackage rec {
+  pname = "systemd-credsubst";
+  version = "0.1.0";
+  src = fetchFromGitHub {
+    owner = "yaxitech";
+    repo = "systemd-credsubst";
+    tag = "v${version}";
+    hash = "sha256-3KbO93OWJuiV8oYLSlqaj0i2x/2GwGxfQ7QwwSrfb1Y=";
+  };
+  cargoHash = "sha256-B2TxFgq/8z0KyL2soFwz/OqFVOVMNP7bamOXg0MuSK8=";
+  meta = {
+    description = "envsubst for systemd credentials";
+    longDescription = "Substitute systemd credential references from ExecStart=/ExecStartPre= calls";
+    homepage = "https://github.com/yaxitech/systemd-credsubst";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    mainProgram = "systemd-credsubst";
+    maintainers = [ lib.maintainers.veehaitch ];
+  };
+}
