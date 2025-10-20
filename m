From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.mfusepy: init at 3.0.0
Date: Mon, 20 Oct 2025 03:10:07 +0000
Message-ID: <453694.patch.01a07e38ba73@nixpkgs.nixlore.dev>
In-Reply-To: <453694@nixpkgs.nixlore.dev>
References: <453694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453694/commits/01a07e38ba73e9ad5790323406c50d8d264e9774
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mfusepy/default.nix        | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/mfusepy/default.nix

diff --git a/pkgs/development/python-modules/mfusepy/default.nix b/pkgs/development/python-modules/mfusepy/default.nix
new file mode 100644
index 000000000000..668ec2506ec3
--- /dev/null
+++ b/pkgs/development/python-modules/mfusepy/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  fuse3,
+}:
+
+let
+  version = "3.0.0";
+in
+buildPythonPackage {
+  pname = "mfusepy";
+  inherit version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mxmlnkn";
+    repo = "mfusepy";
+    tag = "v${version}";
+    hash = "sha256-a0F8zcPfKwkYgbXMrLZZ3+kkMfn+ohqoBFa98yNr8uE=";
+  };
+
+  # If fuse library path cannot be found, use fuse library path in nixpkgs
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace mfusepy.py \
+      --replace-fail "_libfuse_path = find_library('fuse3')" '_libfuse_path = "${lib.getLib fuse3}/lib/libfuse3.so.4"'
+  '';
+
+  build-system = [ setuptools ];
+
+  # https://github.com/NixOS/nixpkgs/blob/1e1947e8b7962c914b725e8b821e311229e632ae/doc/packages/fuse.section.md?plain=1#L10
+  pythonImportsCheck = lib.optionals stdenv.hostPlatform.isLinux [ "mfusepy" ];
+
+  meta = {
+    description = "Ctypes bindings for the high-level API in libfuse 2 and 3";
+    homepage = "https://github.com/mxmlnkn/mfusepy";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ kyehn ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 31fa5a190bf3..9439f51a57df 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9496,6 +9496,8 @@ self: super: with self; {
 
   mficlient = callPackage ../development/python-modules/mficlient { };
 
+  mfusepy = callPackage ../development/python-modules/mfusepy { };
+
   mhcflurry = callPackage ../development/python-modules/mhcflurry { };
 
   mhcgnomes = callPackage ../development/python-modules/mhcgnomes { };
