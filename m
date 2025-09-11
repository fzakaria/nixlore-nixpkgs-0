From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grott: init at 2.8.3
Date: Thu, 11 Sep 2025 02:03:39 +0000
Message-ID: <441941.patch.b92f8d7d1c6d@nixpkgs.nixlore.dev>
In-Reply-To: <441941@nixpkgs.nixlore.dev>
References: <441941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441941/commits/b92f8d7d1c6dbee86080aeb7caf75b65b0c8d72e
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grott/package.nix | 84 +++++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/gr/grott/package.nix

diff --git a/pkgs/by-name/gr/grott/package.nix b/pkgs/by-name/gr/grott/package.nix
new file mode 100644
index 000000000000..7c026ac72ff9
--- /dev/null
+++ b/pkgs/by-name/gr/grott/package.nix
@@ -0,0 +1,84 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+let
+  version = "2.8.3";
+  versionSuffix = "-master";
+in
+python3Packages.buildPythonApplication {
+  pname = "grott";
+  version = "${version}${versionSuffix}";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "johanmeijer";
+    repo = "grott";
+    rev = "fb52e2d4ff3065f60db45a7c2c82f2ad7e9f8463";
+    hash = "sha256-q521T9KZz/QhbSOyNAFsftUZeMLaW/pjmGCJgk2j0Rs=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  postPatch = ''
+    cat > pyproject.toml <<'EOF'
+      [build-system]
+      requires = ["setuptools"]
+      build-backend = "setuptools.build_meta"
+
+      [project]
+      name = "grott"
+      version = "${version}"
+      dependencies = [
+          "paho-mqtt",
+          "requests",
+      ]
+
+      [project.scripts]
+      grott = "grott.__main__:main"
+
+      [tool.setuptools.packages.find]
+      where = ["."]
+
+      [tool.setuptools]
+      py-modules = [
+          "grott",
+          "grottconf",
+          "grottdata",
+          "grottproxy",
+          "grottserver",
+          "grottsniffer",
+      ]
+    EOF
+
+    find .
+    echo
+    echo pyproject.toml:
+    cat pyproject.toml
+    # exit 1
+  '';
+
+  pythonPath = with python3Packages; [
+    paho-mqtt
+    requests
+    # libscrc # optional; not packaged in nixpkgs yet
+  ];
+
+  pythonImportsCheck = [
+    "grott"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Growatt inverter monitor";
+    homepage = "https://github.com/johanmeijer/grott";
+    license = lib.licenses.unfree; # see https://github.com/johanmeijer/grott/issues/512
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.nh2 ];
+  };
+}
