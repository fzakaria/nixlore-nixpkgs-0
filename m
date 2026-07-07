From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.rpkg: init at 1.69
Date: Tue, 07 Jul 2026 07:59:26 +0000
Message-ID: <539188.patch.a59a4ec60ed8@nixpkgs.nixlore.dev>
In-Reply-To: <539188@nixpkgs.nixlore.dev>
References: <539188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539188/commits/a59a4ec60ed8673804815790cb8ad166de927e70
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rpkg/default.nix           | 55 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/development/python-modules/rpkg/default.nix

diff --git a/pkgs/development/python-modules/rpkg/default.nix b/pkgs/development/python-modules/rpkg/default.nix
new file mode 100644
index 000000000000..ddf010193b52
--- /dev/null
+++ b/pkgs/development/python-modules/rpkg/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  argcomplete,
+  cccolutils,
+  gitpython,
+  koji,
+  pycurl,
+  pyyaml,
+  requests,
+  rpm,
+  six,
+}:
+
+buildPythonPackage rec {
+  pname = "rpkg";
+  version = "1.69";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-F+EgJJYeIONhz9dn1UsQPzgAmQTo4dqXzPxFFDXNT8s=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    argcomplete
+    cccolutils
+    gitpython
+    koji
+    pycurl
+    pyyaml
+    requests
+    rpm
+    six
+  ];
+
+  # bin/rpkg is shipped as a plain script.
+  postInstall = ''
+    install -Dm755 bin/rpkg $out/bin/rpkg
+  '';
+
+  pythonImportsCheck = [ "pyrpkg" ];
+
+  meta = {
+    description = "Python library and script for managing RPM package sources in a git repository";
+    homepage = "https://pagure.io/rpkg";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ katexochen ];
+    mainProgram = "rpkg";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1c08fd2d6a8a..a14c5c5f581d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18556,6 +18556,8 @@ self: super: with self; {
 
   rpi-lgpio = callPackage ../development/python-modules/rpi-lgpio { };
 
+  rpkg = callPackage ../development/python-modules/rpkg { };
+
   rplcd = callPackage ../development/python-modules/rplcd { };
 
   rply = callPackage ../development/python-modules/rply { };
