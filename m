From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rendercv-fonts: init at 0.4.0
Date: Sat, 02 Aug 2025 13:37:51 +0000
Message-ID: <430377.patch.b47ee350af73@nixpkgs.nixlore.dev>
In-Reply-To: <430377@nixpkgs.nixlore.dev>
References: <430377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430377/commits/b47ee350af73c7a1c6148eca78973446bdc3f9ec
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rendercv-fonts/default.nix | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/rendercv-fonts/default.nix

diff --git a/pkgs/development/python-modules/rendercv-fonts/default.nix b/pkgs/development/python-modules/rendercv-fonts/default.nix
new file mode 100644
index 000000000000..570aeb766933
--- /dev/null
+++ b/pkgs/development/python-modules/rendercv-fonts/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  pythonOlder,
+  hatchling,
+}:
+
+buildPythonPackage rec {
+  pname = "rendercv-fonts";
+  version = "0.4.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "rendercv";
+    repo = "rendercv-fonts";
+    tag = "v${version}";
+    hash = "sha256-fQ9iNN3hRCrhut+1F6q3dJEWoKUQyPol0/SyTPUPK1c=";
+  };
+
+  build-system = [ hatchling ];
+
+  # pythonRelaxDeps seems not taking effect for the build-system dependencies
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'hatchling==1.26.3' 'hatchling' \
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "rendercv_fonts" ];
+
+  meta = {
+    description = "Python package with some fonts for the rendercv package";
+    homepage = "https://github.com/rendercv/rendercv-fonts";
+    changelog = "https://github.com/rendercv/rendercv-fonts/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e159aab5557c..6149ba8e3452 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15509,6 +15509,8 @@ self: super: with self; {
 
   rencode = callPackage ../development/python-modules/rencode { };
 
+  rendercv-fonts = callPackage ../development/python-modules/rendercv-fonts { };
+
   reno = callPackage ../development/python-modules/reno { };
 
   renson-endura-delta = callPackage ../development/python-modules/renson-endura-delta { };
