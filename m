From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zhong-hong-hvac: init at 1.0.13
Date: Thu, 28 Aug 2025 06:35:49 +0000
Message-ID: <437806.patch.01ed3e1d4be8@nixpkgs.nixlore.dev>
In-Reply-To: <437806@nixpkgs.nixlore.dev>
References: <437806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437806/commits/01ed3e1d4be862617ea5177cb1edae9c125a5532
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zhong-hong-hvac/default.nix               | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/zhong-hong-hvac/default.nix

diff --git a/pkgs/development/python-modules/zhong-hong-hvac/default.nix b/pkgs/development/python-modules/zhong-hong-hvac/default.nix
new file mode 100644
index 000000000000..c04344d1349b
--- /dev/null
+++ b/pkgs/development/python-modules/zhong-hong-hvac/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  attrs,
+  poetry-core,
+}:
+
+buildPythonPackage rec {
+  pname = "zhong-hong-hvac";
+  version = "1.0.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "crhan";
+    repo = "ZhongHongHVAC";
+    tag = "v${version}";
+    hash = "sha256-WLSmzvRydfYhLBZZW4EZDCFXZYqowA6vS0GJUl2UadQ=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [ attrs ];
+
+  # Tests require network hardware connection
+  doCheck = false;
+
+  pythonImportsCheck = [ "zhong_hong_hvac" ];
+
+  meta = {
+    description = "Python library for interfacing with ZhongHong HVAC controller";
+    homepage = "https://github.com/crhan/ZhongHongHVAC";
+    changelog = "https://github.com/crhan/ZhongHongHVAC/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 843a94d16e3d..5629010e36fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20294,6 +20294,8 @@ self: super: with self; {
 
   zhon = callPackage ../development/python-modules/zhon { };
 
+  zhong-hong-hvac = callPackage ../development/python-modules/zhong-hong-hvac { };
+
   ziafont = callPackage ../development/python-modules/ziafont { };
 
   ziamath = callPackage ../development/python-modules/ziamath { };
