From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.gpgmepy: init at 2.0.0
Date: Mon, 18 Aug 2025 20:29:39 +0000
Message-ID: <434821.patch.a02eb9490884@nixpkgs.nixlore.dev>
In-Reply-To: <434821@nixpkgs.nixlore.dev>
References: <434821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434821/commits/a02eb9490884814cd60edbb02b530e06fef505b8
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
index 000000000000..7aa55ce86f7e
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
+  gpgme2,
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
+    gpgme2
+    python.pkgs.setuptools
+    swig
+    writableTmpDirAsHomeHook
+  ];
+
+  makeFlags = [ "COPY_FILES=" ];
+
+  buildInputs = [
+    python
+    gpgme2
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
index 0178d937ca6f..3e1b1bbd0ddb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6229,6 +6229,8 @@ self: super: with self; {
 
   gpgme = callPackage ../development/python-modules/gpgme { inherit (pkgs) gpgme; };
 
+  gpgmepy = toPythonModule (callPackage ../development/python-modules/gpgmepy { });
+
   gphoto2 = callPackage ../development/python-modules/gphoto2 { };
 
   gpib-ctypes = callPackage ../development/python-modules/gpib-ctypes { };
