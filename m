From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.raspyrfm-client: init at 1.2.8
Date: Fri, 22 Aug 2025 04:07:12 +0000
Message-ID: <435762.patch.b0a8e23f89c4@nixpkgs.nixlore.dev>
In-Reply-To: <435762@nixpkgs.nixlore.dev>
References: <435762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435762/commits/b0a8e23f89c4d50c3750d0fcad0803b6b4f8b5c6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../raspyrfm-client/default.nix               | 39 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/python-modules/raspyrfm-client/default.nix

diff --git a/pkgs/development/python-modules/raspyrfm-client/default.nix b/pkgs/development/python-modules/raspyrfm-client/default.nix
new file mode 100644
index 000000000000..8492a29de88c
--- /dev/null
+++ b/pkgs/development/python-modules/raspyrfm-client/default.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "raspyrfm-client";
+  version = "1.2.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "markusressel";
+    repo = "raspyrfm-client";
+    tag = "v${version}";
+    hash = "sha256-WiL69bb4h8xVdMYxAVU0NHEfTWyW2NVR86zigsr5dmk=";
+  };
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail 'subprocess.check_output(["git", "rev-parse", "--abbrev-ref", "HEAD"])' "'master'" \
+      --replace-fail 'GIT_BRANCH = GIT_BRANCH.decode()' ""
+  '';
+
+  build-system = [ setuptools ];
+
+  # Tests require hardware
+  doCheck = false;
+
+  pythonImportsCheck = [ "raspyrfm_client" ];
+
+  meta = {
+    description = "Library to send rc signals with the RaspyRFM module";
+    homepage = "https://github.com/markusressel/raspyrfm-client";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index aafdab065454..bac0f2c89fa2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -15499,6 +15499,8 @@ self: super: with self; {
 
   rarfile = callPackage ../development/python-modules/rarfile { inherit (pkgs) libarchive; };
 
+  raspyrfm-client = callPackage ../development/python-modules/raspyrfm-client { };
+
   rasterio = callPackage ../development/python-modules/rasterio { };
 
   ratarmount = callPackage ../development/python-modules/ratarmount { };
