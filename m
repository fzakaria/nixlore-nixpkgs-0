From: "PranavU-Coder" <pranavu8406@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hubfetch: init at 1.0.2
Date: Thu, 02 Apr 2026 17:36:08 +0000
Message-ID: <506068.patch.dda93b1592ee@nixpkgs.nixlore.dev>
In-Reply-To: <506068@nixpkgs.nixlore.dev>
References: <506068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506068/commits/dda93b1592ee314e09123dfec1fad25428f61b27
X-GitHub-Login: PranavU-Coder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/hubfetch/package.nix | 36 ++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/hu/hubfetch/package.nix

diff --git a/pkgs/by-name/hu/hubfetch/package.nix b/pkgs/by-name/hu/hubfetch/package.nix
new file mode 100644
index 000000000000..1e4470b1ea5f
--- /dev/null
+++ b/pkgs/by-name/hu/hubfetch/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  python3,
+  fetchPypi,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "hubfetch";
+  version = "1.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-L31RCunKz4elsGJL02oR1z8In1ge0LZ5RAA9X4jQhHk=";
+  };
+
+  build-system = [
+    python3.pkgs.hatchling
+  ];
+
+  dependencies = [
+    python3.pkgs.click
+    python3.pkgs.requests
+    python3.pkgs.rich
+  ];
+
+  doCheck = false;
+
+  meta = {
+    description = "A CLI ricing tool designed to fetch GitHub user stats";
+    homepage = "https://github.com/PranavU-Coder/hubfetch";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "hubfetch";
+  };
+}
