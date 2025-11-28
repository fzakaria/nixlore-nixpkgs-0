From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gpgmepy: init at 2.0.0
Date: Fri, 28 Nov 2025 20:32:02 +0000
Message-ID: <466047.patch.f54a644493b1@nixpkgs.nixlore.dev>
In-Reply-To: <466047@nixpkgs.nixlore.dev>
References: <466047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466047/commits/f54a644493b1591c220ea576b47e39885abdb313
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gpgmepy/default.nix        | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/gpgmepy/default.nix

diff --git a/pkgs/development/python-modules/gpgmepy/default.nix b/pkgs/development/python-modules/gpgmepy/default.nix
new file mode 100644
index 000000000000..db1d44044da2
--- /dev/null
+++ b/pkgs/development/python-modules/gpgmepy/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  python,
+  fetchFromGitHub,
+  autoreconfHook,
+  swig,
+  gnupg,
+  libgpg-error,
+  gpgme,
+  stdenv,
+  writableTmpDirAsHomeHook,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gpgmepy";
+  version = "2.0.0";
+
+  src = fetchFromGitHub {
+    owner = "gpg";
+    repo = "gpgmepy";
+    tag = "gpgmepy-${finalAttrs.version}";
+    hash = "sha256-HLbULAo5y1Ba1bweGrAjd/sJdNwEq8hyR8AMRCZwi0E=";
+  };
+
+  postPatch = ''
+    # Upstream uses git to determine the release commit, unfortunately
+    # the build does not handle the default properly failing with:
+    # Invalid version: '2.0.0-unknown'
+    substituteInPlace autogen.sh \
+      --replace-fail 'tmp="-unknown"' 'tmp=""'
+
+    # The build copies gpgme.h from the gpgme2 package, which is read-only in nix.
+    # For some odd reason the build wants write access to gpgme.h, which fails
+    # unless patched as follows:
+    substituteInPlace setup.py.in \
+      --replace-fail 'shutil.copy2(source_name, sink_name)' \
+                     'shutil.copy2(source_name, sink_name); os.chmod(sink_name, 0o644)'
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    libgpg-error
+    gnupg
+    gpgme
+    python.pkgs.setuptools
+    swig
+    writableTmpDirAsHomeHook
+  ];
+
+  makeFlags = [ "COPY_FILES=" ];
+
+  buildInputs = [
+    python
+    gpgme
+    libgpg-error
+  ];
+
+  pythonImportsCheck = [
+    "gpg"
+  ];
+
+  meta = {
+    description = "Python bindings for GPGME";
+    homepage = "https://gnupg.org/software/gpgme/index.html";
+    changelog = "https://git.gnupg.org/cgi-bin/gitweb.cgi?p=gpgmepy.git;f=NEWS;hb=gpgmepy-${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl2Only
+      lgpl21Only
+    ];
+    maintainers = with lib.maintainers; [ afh ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 76e5dfc3a2bc..6c145718a744 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6374,6 +6374,8 @@ self: super: with self; {
 
   gpgme = callPackage ../development/python-modules/gpgme { inherit (pkgs) gpgme; };
 
+  gpgmepy = toPythonModule (callPackage ../development/python-modules/gpgmepy { });
+
   gphoto2 = callPackage ../development/python-modules/gphoto2 { };
 
   gpib-ctypes = callPackage ../development/python-modules/gpib-ctypes { };
