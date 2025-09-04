From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.appium-python-client: init at 5.2.4
Date: Thu, 04 Sep 2025 09:22:12 +0000
Message-ID: <440097.patch.e1fd483fd77f@nixpkgs.nixlore.dev>
In-Reply-To: <440097@nixpkgs.nixlore.dev>
References: <440097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440097/commits/e1fd483fd77f2c5ec9b2187d7331aa649dbc61de
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../appium-python-client/default.nix          | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/appium-python-client/default.nix

diff --git a/pkgs/development/python-modules/appium-python-client/default.nix b/pkgs/development/python-modules/appium-python-client/default.nix
new file mode 100644
index 000000000000..4d59e67e0fb5
--- /dev/null
+++ b/pkgs/development/python-modules/appium-python-client/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  selenium,
+}:
+
+buildPythonPackage rec {
+  pname = "appium-python-client";
+  version = "5.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "appium";
+    repo = "python-client";
+    tag = "v${version}";
+    sha256 = "sha256-oZquEwA1iNIVftt9XBdDfCoI3DLh7eM5/ATcrjJL+jA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    selenium
+  ];
+
+  pythonImportsCheck = [ "appium" ];
+
+  meta = {
+    description = "Cross-platform automation framework for all kinds of apps, built on top of the W3C WebDriver protocol";
+    homepage = "https://appium.io/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ eyjhb ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index acfab6557f9e..45a2c2ca1598 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -801,6 +801,8 @@ self: super: with self; {
 
   appimage = callPackage ../development/python-modules/appimage { };
 
+  appium-python-client = callPackage ../development/python-modules/appium-python-client { };
+
   apple-weatherkit = callPackage ../development/python-modules/apple-weatherkit { };
 
   applicationinsights = callPackage ../development/python-modules/applicationinsights { };
