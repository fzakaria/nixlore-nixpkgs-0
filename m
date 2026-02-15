From: "sadneo" <haywardeel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bigsay: init at 0.1.0
Date: Sun, 15 Feb 2026 04:41:10 +0000
Message-ID: <490567.patch.55c00be4fc7c@nixpkgs.nixlore.dev>
In-Reply-To: <490567@nixpkgs.nixlore.dev>
References: <490567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490567/commits/55c00be4fc7c5dd98991c45b6a2cac9cf73e2124
X-GitHub-Login: sadneo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bigsay/package.nix | 43 ++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/bi/bigsay/package.nix

diff --git a/pkgs/by-name/bi/bigsay/package.nix b/pkgs/by-name/bi/bigsay/package.nix
new file mode 100644
index 000000000000..1ed2f946541f
--- /dev/null
+++ b/pkgs/by-name/bi/bigsay/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  gtk4,
+  gobject-introspection,
+  pkg-config,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "bigsay";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "sadneo";
+    repo = "bigsay";
+    rev = "v${version}";
+    hash = "sha256-vRNIa9AnH/e7VxpHR1m2ono9F4Wev4uPd1HayYRj6XY=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gobject-introspection
+    wrapGAppsHook4
+    python3Packages.hatchling
+  ];
+
+  buildInputs = [
+    gtk4
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    pygobject3
+  ];
+
+  meta = with lib; {
+    description = "GTK4 text display tool";
+    license = licenses.mit;
+    mainProgram = "bigsay";
+  };
+}
