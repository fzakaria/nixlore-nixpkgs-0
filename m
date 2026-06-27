From: "Darkone Linux" <darkone@darkone.yt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.pypilot-data: init at 0.1.0
Date: Sat, 27 Jun 2026 11:02:02 +0000
Message-ID: <535993.patch.52f9e43be3b6@nixpkgs.nixlore.dev>
In-Reply-To: <535993@nixpkgs.nixlore.dev>
References: <535993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535993/commits/52f9e43be3b61badf4db206552db27a9ac75bc3d
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pypilot-data/default.nix   | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/python-modules/pypilot-data/default.nix

diff --git a/pkgs/development/python-modules/pypilot-data/default.nix b/pkgs/development/python-modules/pypilot-data/default.nix
new file mode 100644
index 000000000000..3828fc9e0763
--- /dev/null
+++ b/pkgs/development/python-modules/pypilot-data/default.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage {
+  pname = "pypilot-data";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "pypilot";
+    repo = "pypilot_data";
+    rev = "1df915910725d586cb846cdca42ee445c2709ff6";
+    hash = "sha256-UN4QuiLdRKXzOhYZKvRCeWr/BqEr8EdvYQ+5L1Z4L+M=";
+  };
+
+  pyproject = true;
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "pypilot_data" ];
+
+  meta = {
+    description = "Shared data files for the pypilot autopilot";
+    homepage = "https://github.com/pypilot/pypilot_data";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.darkone ];
+    platforms = lib.platforms.linux;
+  };
+}
