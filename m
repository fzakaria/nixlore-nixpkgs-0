From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python313Packages.python3-nmap: init at 1.9.2
Date: Fri, 26 Dec 2025 09:13:15 +0000
Message-ID: <474283.patch.7dfe0483237f@nixpkgs.nixlore.dev>
In-Reply-To: <474283@nixpkgs.nixlore.dev>
References: <474283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474283/commits/7dfe0483237fecfcfc8fdcf95a505b9295cbf391
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Library which helps in using nmap port scanner

https://github.com/nmmapper/python3-nmap
---
 .../python-modules/python3-nmap/default.nix   | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/python3-nmap/default.nix

diff --git a/pkgs/development/python-modules/python3-nmap/default.nix b/pkgs/development/python-modules/python3-nmap/default.nix
new file mode 100644
index 000000000000..c41f20fc6acf
--- /dev/null
+++ b/pkgs/development/python-modules/python3-nmap/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  simplejson,
+}:
+
+buildPythonPackage rec {
+  pname = "python3-nmap";
+  version = "1.9.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nmmapper";
+    repo = "python3-nmap";
+    tag = version;
+    hash = "sha256-d/rH3aRNh9SDyVvbiTFCQyfZ6amtnH2iSwKqTOlVLNY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ simplejson ];
+
+  pythonImportsCheck = [ "nmap3" ];
+
+  # Module has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Library which helps in using nmap port scanner";
+    homepage = "https://github.com/nmmapper/python3-nmap";
+    changelog = "https://github.com/nmmapper/python3-nmap/releases/tag/${src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e45622952ab8..f3f78755ab6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15593,6 +15593,8 @@ self: super: with self; {
 
   python3-gnutls = callPackage ../development/python-modules/python3-gnutls { };
 
+  python3-nmap = callPackage ../development/python-modules/python3-nmap { };
+
   python3-openid = callPackage ../development/python-modules/python3-openid { };
 
   python3-saml = callPackage ../development/python-modules/python3-saml { };
