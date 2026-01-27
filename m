From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pretix.plugins.worldlinedirect: init at 1.1.0
Date: Tue, 27 Jan 2026 22:07:46 +0000
Message-ID: <484534.patch.95848824899e@nixpkgs.nixlore.dev>
In-Reply-To: <484534@nixpkgs.nixlore.dev>
References: <484534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484534/commits/95848824899ea5c2520b0755784a1611df348e85
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/worldlinedirect/package.nix       | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix

diff --git a/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix b/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix
new file mode 100644
index 000000000000..d2de73989ff0
--- /dev/null
+++ b/pkgs/by-name/pr/pretix/plugins/worldlinedirect/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pretix-plugin-build,
+  setuptools,
+  onlinepayments-sdk-python3,
+}:
+
+buildPythonPackage rec {
+  pname = "pretix-worldlinedirect";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "pretix-worldlinedirect";
+    rev = "v${version}";
+    hash = "sha256-ofDGbRYTA2GTnVexn0dE6Iftq6+MkigOXWVR4kPUJzY=";
+  };
+
+  build-system = [
+    pretix-plugin-build
+    setuptools
+  ];
+
+  dependencies = [
+    onlinepayments-sdk-python3
+  ];
+
+  pythonImportsCheck = [
+    "pretix_payonegopay"
+    "pretix_worldlinedirect"
+  ];
+
+  meta = {
+    description = "A pretix plugin to accept payments through Worldline Direct";
+    homepage = "https://github.com/pretix/pretix-worldlinedirect";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
