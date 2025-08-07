From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] komari-agent: init at 1.0.32
Date: Thu, 07 Aug 2025 13:06:13 +0000
Message-ID: <431743.patch.1325e54eb17e@nixpkgs.nixlore.dev>
In-Reply-To: <431743@nixpkgs.nixlore.dev>
References: <431743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431743/commits/1325e54eb17e381c7e631fb974e9e6ffd3945042
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komari-agent/package.nix | 37 ++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ko/komari-agent/package.nix

diff --git a/pkgs/by-name/ko/komari-agent/package.nix b/pkgs/by-name/ko/komari-agent/package.nix
new file mode 100644
index 000000000000..efbd7f58f3e0
--- /dev/null
+++ b/pkgs/by-name/ko/komari-agent/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "komari-agent";
+  version = "1.0.32";
+
+  src = fetchFromGitHub {
+    owner = "komari-monitor";
+    repo = "komari-agent";
+    rev = version;
+    hash = "sha256-Zh1YYDMZXw2KILhMemGWO/BcOxNaeJ1gCoDCkRQ/kAw=";
+  };
+
+  vendorHash = "sha256-Wt2A3rGnY8vpdbWRz9tWBz+PcVxATCjjCwm/YXQz1RY=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/komari-monitor/komari-agent/update.CurrentVersion=${version}"
+  ];
+
+  doCheck = false;
+
+  meta = {
+    homepage = "https://github.com/komari-monitor/komari-agent";
+    description = "A lightweight server probe for simple, efficient monitoring";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mlyxshi
+    ];
+    mainProgram = "komari-agent";
+  };
+}
