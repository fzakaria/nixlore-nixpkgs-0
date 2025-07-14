From: "Jamal Habash" <git@jamal.haba.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ziti: init at v1.5.4
Date: Mon, 14 Jul 2025 17:37:10 +0000
Message-ID: <425154.patch.140b5c84c271@nixpkgs.nixlore.dev>
In-Reply-To: <425154@nixpkgs.nixlore.dev>
References: <425154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425154/commits/140b5c84c271648341c856dd7fe84638d9778dd7
X-GitHub-Login: jamalhabash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openziti/ziti/releases/tag/v1.5.4
---
 pkgs/by-name/zi/ziti/package.nix | 41 ++++++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/zi/ziti/package.nix

diff --git a/pkgs/by-name/zi/ziti/package.nix b/pkgs/by-name/zi/ziti/package.nix
new file mode 100644
index 000000000000..e9b27a626115
--- /dev/null
+++ b/pkgs/by-name/zi/ziti/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "ziti";
+  version = "1.5.4";
+
+  src = fetchFromGitHub {
+    owner = "openziti";
+    repo = "ziti";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-u8OMnSUKlOiQtPtJLQrUX6M5IddDTds/77RHcAyhWeQ=";
+  };
+
+  vendorHash = "sha256-P9+trbU6lLv/jMXojI+BwQovsrBwkO+vr/pdJgdx0wo=";
+
+  subPackages = [
+    "ziti"
+    "controller"
+    "router"
+  ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/openziti/ziti/common/version.Version=v${finalAttrs.version}"
+    "-X github.com/openziti/ziti/common/version.Revision=v${finalAttrs.version}"
+  ];
+
+  meta = {
+    description = "CLI for working with a Ziti deployment";
+    changelog = "https://github.com/openziti/ziti/releases/tag/v${finalAttrs.version}";
+    homepage = "https://openziti.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jamalhabash ];
+    mainProgram = "ziti";
+  };
+})
