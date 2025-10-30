From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.nonestorage: init at 0.1.0
Date: Thu, 30 Oct 2025 09:25:08 +0000
Message-ID: <456945.patch.04a35bc5efea@nixpkgs.nixlore.dev>
In-Reply-To: <456945@nixpkgs.nixlore.dev>
References: <456945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456945/commits/04a35bc5efea0e39ad732692ed9c5e93bdfaaa8b
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nonestorage/default.nix    | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/nonestorage/default.nix

diff --git a/pkgs/development/python-modules/nonestorage/default.nix b/pkgs/development/python-modules/nonestorage/default.nix
new file mode 100644
index 000000000000..3919754935d6
--- /dev/null
+++ b/pkgs/development/python-modules/nonestorage/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "nonestorage";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nonebot";
+    repo = "nonestorage";
+    tag = "v${version}";
+    hash = "sha256-Y8Ywpp5/FRT8jIhSaMtuzMXs3UJROh5SrFdIZD7ysBA=";
+  };
+
+  build-system = [ hatchling ];
+
+  pythonImportsCheck = [ "nonestorage" ];
+
+  # no test
+  doCheck = false;
+
+  meta = {
+    description = "Simple library that provides local storage folder detect";
+    homepage = "https://github.com/nonebot/nonestorage";
+    changelog = "https://github.com/nonebot/nonestorage/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ moraxyc ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e4334ca2a112..0128da654ac5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10682,6 +10682,8 @@ self: super: with self; {
 
   noneprompt = callPackage ../development/python-modules/noneprompt { };
 
+  nonestorage = callPackage ../development/python-modules/nonestorage { };
+
   norfair = callPackage ../development/python-modules/norfair { };
 
   normality = callPackage ../development/python-modules/normality { };
