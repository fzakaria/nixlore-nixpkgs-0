From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] otterwiki: init at 2.17.3
Date: Fri, 05 Sep 2025 20:17:29 +0000
Message-ID: <440513.patch.f5403c55a994@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513/commits/f5403c55a9948f28e9f307e9268930db053f5880
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otterwiki/package.nix | 72 +++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/ot/otterwiki/package.nix

diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
new file mode 100644
index 000000000000..8b8cebd598c3
--- /dev/null
+++ b/pkgs/by-name/ot/otterwiki/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  python3,
+  fetchPypi,
+}:
+
+let
+  python = python3;
+
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "otterwiki";
+  version = "2.17.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "redimp";
+    repo = "otterwiki";
+    tag = "v${version}";
+    hash = "sha256-qvSA2SrU2TD2tEb4LS1d2piKC6k3QSBNvR0a7tLGMYA=";
+  };
+
+  build-system = with python.pkgs; [ setuptools ];
+
+  pythonRelaxDeps = true;
+  dependencies = with python.pkgs; [
+    werkzeug
+    flask-login
+    flask-mail
+    sqlalchemy
+    flask-sqlalchemy
+    flask
+    jinja2
+    gitpython
+    cython
+
+    # app depends on a version of mistune older than the one in nixpkgs
+    (mistune.overridePythonAttrs (oldAttrs: rec {
+      version = "2.0.5";
+      src = fetchPypi {
+        inherit (oldAttrs) pname;
+        inherit version;
+        hash = "sha256-AkYRPLJJLbh1xr5Wl0p8iTMzvybNkokchfYxUc7gnTQ=";
+      };
+    }))
+
+    pygments
+    pillow
+    pyyaml
+    unidiff
+    beautifulsoup4
+    pluggy
+    regex
+    feedgen
+  ];
+
+  passthru = {
+    inherit python;
+    wsgiModule = "otterwiki.server:app";
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Minimalistic wiki powered by python, markdown and git";
+    homepage = "https://otterwiki.com/";
+    changelog = "https://github.com/redimp/otterwiki/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+}
