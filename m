From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.casatasks: init at 6.7.5.18
Date: Tue, 07 Apr 2026 17:51:28 +0000
Message-ID: <507670.patch.2c57d93813ca@nixpkgs.nixlore.dev>
In-Reply-To: <507670@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670/commits/2c57d93813ca69530bb938d349e6b742a6b097d3
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/casatasks/default.nix      | 106 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/python-modules/casatasks/default.nix

diff --git a/pkgs/development/python-modules/casatasks/default.nix b/pkgs/development/python-modules/casatasks/default.nix
new file mode 100644
index 000000000000..f778b3340490
--- /dev/null
+++ b/pkgs/development/python-modules/casatasks/default.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchgit,
+  fetchurl,
+  common-updater-scripts,
+  curl,
+  gnugrep,
+  gnused,
+  writeShellScript,
+  jdk,
+  wheel,
+  casatools,
+  casaconfig,
+  matplotlib,
+  scipy,
+  certifi,
+  pyerfa,
+  setuptools,
+  pipInstallHook,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "casatasks";
+  version = "6.7.5.18";
+
+  src = fetchgit {
+    url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    fetchSubmodules = false;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/casatasks";
+
+  format = "other";
+
+  nativeBuildInputs = [
+    jdk
+    wheel
+    setuptools
+    pipInstallHook
+  ];
+
+  propagatedBuildInputs = [
+    casatools
+    casaconfig
+    matplotlib
+    scipy
+    certifi
+    pyerfa
+  ];
+
+  jarName = "xml-casa-assembly-1.88.jar";
+
+  xml_jar = fetchurl {
+    url = "http://casa.nrao.edu/download/devel/xml-casa/java/${finalAttrs.jarName}";
+    hash = "sha256-UJCiXLXAe7Prm1qGXJ9jbuZcgKhPTSrU8qnf4C5Goxs="; # xml-jar
+  };
+
+  postPatch = ''
+    mkdir -p java
+    cp ${finalAttrs.xml_jar} java/${finalAttrs.jarName}
+  '';
+
+  buildPhase = ''
+      runHook preBuild
+      export HOME=$(mktemp -d)
+      mkdir -p $HOME/.casa/data
+      cat > $HOME/.casa/config.py <<EOF
+    measures_auto_update=False
+    data_auto_update=False
+    EOF
+      python setup.py bdist_wheel --version ${finalAttrs.version}
+      runHook postBuild
+  '';
+
+  # Tests require a full CASA data directory and network access
+  doCheck = false;
+
+  passthru.updateScript = writeShellScript "update-casatasks" ''
+    set -euo pipefail
+    version=$(${lib.getExe curl} -s https://pypi.org/pypi/casatasks/json | ${lib.getExe gnugrep} -oP '"version"\s*:\s*"\K[^"]+' | head -1)
+    ${lib.getExe' common-updater-scripts "update-source-version"} python3Packages.casatasks "$version"
+
+    # Extract the jar filename from the xml-casa script at the new tag
+    jar_name=$(${lib.getExe curl} -s \
+      "https://open-bitbucket.nrao.edu/rest/api/1.0/projects/CASA/repos/casa6/raw/casatools/scripts/xml-casa?at=refs/tags/$version" | \
+      ${lib.getExe gnugrep} -oP '(?<=jarfile_name = ").*(?=")')
+    jar_url="http://casa.nrao.edu/download/devel/xml-casa/java/$jar_name"
+    jar_sri=$(nix-prefetch-url --type sha256 "$jar_url" | xargs nix hash convert --hash-algo sha256 --to sri)
+
+    nix_file=pkgs/development/python-modules/casatasks/default.nix
+    ${lib.getExe gnused} -i \
+      -e "s|xml-casa-assembly-[^ \"]*\.jar|$jar_name|" \
+      -e "s|hash = \"sha256-.*\"; # xml-jar|hash = \"$jar_sri\"; # xml-jar|" \
+      "$nix_file"
+  '';
+
+  meta = {
+    description = "High-level Python tasks for radio astronomy data reduction";
+    homepage = "https://casa.nrao.edu/";
+    license = lib.licenses.lgpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ kiranshila ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 18de7e99c268..6c9c2813b518 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2509,6 +2509,8 @@ self: super: with self; {
     }
   );
 
+  casatasks = callPackage ../development/python-modules/casatasks { };
+
   casatools = callPackage ../development/python-modules/casatools { };
 
   case-converter = callPackage ../development/python-modules/case-converter { };
