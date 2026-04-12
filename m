From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.mpris-server: init at 0.9.6
Date: Sun, 12 Apr 2026 21:30:45 +0000
Message-ID: <509384.patch.7886aef49a53@nixpkgs.nixlore.dev>
In-Reply-To: <509384@nixpkgs.nixlore.dev>
References: <509384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509384/commits/7886aef49a532866a3327c0fbfc48c325969c5ca
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mpris-server/default.nix   | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/mpris-server/default.nix

diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
new file mode 100644
index 000000000000..e2a52d71de5d
--- /dev/null
+++ b/pkgs/development/python-modules/mpris-server/default.nix
@@ -0,0 +1,53 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, setuptools
+, emoji
+, pydbus
+, pygobject3
+, strenum
+, unidecode
+}:
+
+buildPythonPackage rec {
+  pname = "mpris-server";
+  version = "0.9.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "mpris_server";
+    inherit version;
+    hash = "sha256-T0ZeDQiYIAhKR8aw3iv3rtwzc+R0PTQuIh6+Hi4rIHQ=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    emoji
+    pydbus
+    pygobject3
+    strenum
+    unidecode
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "mpris_server" ];
+
+  meta = {
+    description = "Integrate MPRIS Media Player support into your app";
+    longDescription = ''
+      mpris_server provides adapters to integrate MPRIS support in your
+      media player or device. Whereas existing MPRIS libraries for Python
+      implement clients for apps with existing MPRIS support, mpris_server
+      is a library used to implement MPRIS support in apps that don't
+      already have it.
+    '';
+    homepage = "https://github.com/alexdelorenzo/mpris_server";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91208e3b4e53..af893e413b94 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10262,6 +10262,8 @@ self: super: with self; {
 
   mprisify = callPackage ../development/python-modules/mprisify { };
 
+  mpris-server = callPackage ../development/python-modules/mpris-server { };
+
   mpv = callPackage ../development/python-modules/mpv { inherit (pkgs) mpv; };
 
   mpyq = callPackage ../development/python-modules/mpyq { };
