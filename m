From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mprisify: init at 1.0.0
Date: Sun, 12 Oct 2025 15:58:19 +0000
Message-ID: <451380.patch.bfd50c9548f7@nixpkgs.nixlore.dev>
In-Reply-To: <451380@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380/commits/bfd50c9548f757da271091953adada2e699b560a
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mprisify/default.nix       | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/mprisify/default.nix

diff --git a/pkgs/development/python-modules/mprisify/default.nix b/pkgs/development/python-modules/mprisify/default.nix
new file mode 100644
index 000000000000..bf91f8e449f2
--- /dev/null
+++ b/pkgs/development/python-modules/mprisify/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  pydbus,
+  pygobject3,
+  setuptools,
+  strenum,
+}:
+buildPythonPackage rec {
+  pname = "mprisify";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitLab {
+    owner = "zehkira";
+    repo = "mprisify";
+    tag = "v${version}";
+    hash = "sha256-05i3N61cqRgGaBjYOEhxeCSV2wDh9yMaXTvEZ/JGrZo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pydbus
+    pygobject3
+    strenum
+  ];
+
+  pythonImportsCheck = [ "mprisify" ];
+
+  meta = {
+    description = "Python MPRIS server library for Linux media player apps";
+    homepage = "https://gitlab.com/zehkira/mprisify";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ quadradical ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4334ca2a112..e554826924fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9786,6 +9786,8 @@ self: super: with self; {
 
   mpris-server = callPackage ../development/python-modules/mpris-server { };
 
+  mprisify = callPackage ../development/python-modules/mprisify { };
+
   mpv = callPackage ../development/python-modules/mpv { inherit (pkgs) mpv; };
 
   mpyq = callPackage ../development/python-modules/mpyq { };
