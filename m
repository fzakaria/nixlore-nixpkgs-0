From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.weblate-fonts: init at 2026.1
Date: Sat, 07 Mar 2026 23:12:09 +0000
Message-ID: <497726.patch.d2ed0d3745b6@nixpkgs.nixlore.dev>
In-Reply-To: <497726@nixpkgs.nixlore.dev>
References: <497726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497726/commits/d2ed0d3745b62cdcc4e6531df6be643fd66832dd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/weblate-fonts/default.nix  | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/weblate-fonts/default.nix

diff --git a/pkgs/development/python-modules/weblate-fonts/default.nix b/pkgs/development/python-modules/weblate-fonts/default.nix
new file mode 100644
index 000000000000..f2285cde663e
--- /dev/null
+++ b/pkgs/development/python-modules/weblate-fonts/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "weblate-fonts";
+  version = "2026.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "WeblateOrg";
+    repo = "fonts";
+    tag = finalAttrs.version;
+    hash = "sha256-JFnLi7ezme3yNo8e0Xjmvf/ejSaeTzzaJD5CMK4I9QM=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "uv_build>=0.9.15,<0.10.0" \
+        "uv_build"
+  '';
+
+  build-system = [
+    uv-build
+  ];
+
+  pythonImportsCheck = [ "weblate_fonts" ];
+
+  meta = {
+    description = "Weblate fonts collection";
+    homepage = "https://github.com/WeblateOrg/fonts";
+    changelog = "https://github.com/WeblateOrg/fonts/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      cc0
+      ofl
+    ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e047fd2d88f..798816cd338f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20877,6 +20877,8 @@ self: super: with self; {
 
   webio-api = callPackage ../development/python-modules/webio-api { };
 
+  weblate-fonts = callPackage ../development/python-modules/weblate-fonts { };
+
   weblate-language-data = callPackage ../development/python-modules/weblate-language-data { };
 
   weblate-schemas = callPackage ../development/python-modules/weblate-schemas { };
