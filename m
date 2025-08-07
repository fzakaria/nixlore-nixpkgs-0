From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] komari-agent: init at 1.0.32
Date: Thu, 07 Aug 2025 12:48:06 +0000
Message-ID: <431740.patch.58af1fa4c2d9@nixpkgs.nixlore.dev>
In-Reply-To: <431740@nixpkgs.nixlore.dev>
References: <431740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431740/commits/58af1fa4c2d95b6a889a7a2cee371aef16843f3b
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
index 000000000000..ce6e7e399ca5
--- /dev/null
+++ b/pkgs/by-name/ko/komari-agent/package.nix
@@ -0,0 +1,37 @@
+{
+  lib, 
+  buildGoModule, 
+  fetchFromGitHub 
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
