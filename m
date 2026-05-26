From: "MBanucu" <michael.banucu@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.exfat-raw: init at 0.1.0
Date: Tue, 26 May 2026 19:14:11 +0000
Message-ID: <524550.patch.d863e8c9fa63@nixpkgs.nixlore.dev>
In-Reply-To: <524550@nixpkgs.nixlore.dev>
References: <524550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524550/commits/d863e8c9fa63b77c685b5533789c2726e1131a0e
X-GitHub-Login: MBanucu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++++
 .../python-modules/exfat-raw/default.nix      | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 3 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/exfat-raw/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 23cf0097e5d6..75c1a773bc0e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17393,6 +17393,12 @@
     githubId = 613740;
     name = "Martin Baillie";
   };
+  mbanucu = {
+    email = "michael.banucu@googlemail.com";
+    github = "MBanucu";
+    githubId = 23436598;
+    name = "Michael Banucu";
+  };
   mbe = {
     email = "brandonedens@gmail.com";
     github = "brandonedens";
diff --git a/pkgs/development/python-modules/exfat-raw/default.nix b/pkgs/development/python-modules/exfat-raw/default.nix
new file mode 100644
index 000000000000..8625d5775ade
--- /dev/null
+++ b/pkgs/development/python-modules/exfat-raw/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+}:
+
+buildPythonPackage rec {
+  pname = "exfat-raw";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MBanucu";
+    repo = "exfat-raw";
+    rev = "v${version}";
+    hash = "sha256-nmWMmU6GNnb2vi9ebC0brpCfyFdBICdAraOqhspesng=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  meta = with lib; {
+    description = "Raw block-level read/write of exFAT filesystem timestamps (birth time, modification time)";
+    homepage = "https://github.com/MBanucu/exfat-raw";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ mbanucu ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ed1ce5b08d2..5a83bff6761f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5266,6 +5266,8 @@ self: super: with self; {
 
   executorch = callPackage ../development/python-modules/executorch { };
 
+  exfat-raw = callPackage ../development/python-modules/exfat-raw { };
+
   exif = callPackage ../development/python-modules/exif { };
 
   exifread = callPackage ../development/python-modules/exifread { };
