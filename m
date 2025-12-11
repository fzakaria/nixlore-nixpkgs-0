From: "Hero" <hero@herogamers.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] binwalk2,python3Packages.binwalk-full: init at 2.4.3
Date: Thu, 11 Dec 2025 21:41:05 +0000
Message-ID: <469982.patch.a2b52a299557@nixpkgs.nixlore.dev>
In-Reply-To: <469982@nixpkgs.nixlore.dev>
References: <469982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469982/commits/a2b52a299557bc585dc69fb5fe1237625f0bea33
X-GitHub-Login: HeroGamers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Binwalk v2 was removed in PR #357991, this commit reverts the removal.
Although the binwalk v2 fork by OSPG is already EOD, many (including myself) are still using binwalk v2 instead of the Rust rewrite (v3), mostly due to binwalk v2 being able to recognize files that binwalk v3 still fails to recognize (especially in CTFs).
Until binwalk v3 no longer has these issues, binwalk v2 is still useful in some cases.
There is an Issue open on ReFirmLabs' repository regarding the issue: https://github.com/ReFirmLabs/binwalk/issues/829
---
 pkgs/by-name/bi/binwalk2/package.nix          |  6 ++
 .../python-modules/binwalk/default.nix        | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/bi/binwalk2/package.nix
 create mode 100644 pkgs/development/python-modules/binwalk/default.nix

diff --git a/pkgs/by-name/bi/binwalk2/package.nix b/pkgs/by-name/bi/binwalk2/package.nix
new file mode 100644
index 000000000000..ab62ae636e99
--- /dev/null
+++ b/pkgs/by-name/bi/binwalk2/package.nix
@@ -0,0 +1,6 @@
+{
+  python3Packages,
+}:
+
+with python3Packages;
+toPythonApplication binwalk
diff --git a/pkgs/development/python-modules/binwalk/default.nix b/pkgs/development/python-modules/binwalk/default.nix
new file mode 100644
index 000000000000..cbbf14bbe09f
--- /dev/null
+++ b/pkgs/development/python-modules/binwalk/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  stdenv,
+  zlib,
+  xz,
+  gzip,
+  bzip2,
+  gnutar,
+  p7zip,
+  cabextract,
+  cramfsprogs,
+  cramfsswap,
+  sasquatch,
+  setuptools,
+  squashfsTools,
+  matplotlib,
+  pycrypto,
+  pyqtgraph,
+  pyqt5,
+  pytestCheckHook,
+  yaffshiv,
+  visualizationSupport ? false,
+}:
+
+buildPythonPackage rec {
+  pname = "binwalk${lib.optionalString visualizationSupport "-full"}";
+  version = "2.4.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OSPG";
+    repo = "binwalk";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-kabibUMh5HyAJCXOyZo3QSNIVz8fER4Xivuv9E3CfEE=";
+  };
+
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [
+    zlib
+    xz
+    gzip
+    bzip2
+    gnutar
+    p7zip
+    cabextract
+    squashfsTools
+    xz
+    pycrypto
+    yaffshiv
+  ]
+  ++ lib.optionals visualizationSupport [
+    matplotlib
+    pyqtgraph
+    pyqt5
+  ]
+  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+    cramfsprogs
+    cramfsswap
+    sasquatch
+  ];
+
+  # setup.py only installs version.py during install, not test
+  postPatch = ''
+    echo '__version__ = "${version}"' > src/binwalk/core/version.py
+  '';
+
+  # binwalk wants to access ~/.config/binwalk/magic
+  preCheck = ''
+    HOME=$(mktemp -d)
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "binwalk" ];
+
+  # add an alias for binwalk2 for using at the same time as binwalk v3
+  postInstall = ''
+    ln -s "$out/bin/binwalk" "$out/bin/binwalk2"
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/OSPG/binwalk";
+    description = "Tool for searching a given binary image for embedded files";
+    mainProgram = "binwalk";
+    maintainers = [ maintainers.hero ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4518f9bb5f45..02e63e45b5e8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1966,6 +1966,10 @@ self: super: with self; {
 
   binsync = callPackage ../development/python-modules/binsync { };
 
+  binwalk = callPackage ../development/python-modules/binwalk { };
+
+  binwalk-full = self.binwalk.override { visualizationSupport = true; };
+
   biocframe = callPackage ../development/python-modules/biocframe { };
 
   biocutils = callPackage ../development/python-modules/biocutils { };
