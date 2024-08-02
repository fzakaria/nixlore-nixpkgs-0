From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.vsjetpack: init at 0.4.0
Date: Fri, 02 Aug 2024 19:11:43 +0000
Message-ID: <331833.patch.d252fe2004b4@nixpkgs.nixlore.dev>
In-Reply-To: <331833@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833/commits/d252fe2004b457f3e575b6b5d465fddc598239de
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/vsjetpack/default.nix      | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/vsjetpack/default.nix

diff --git a/pkgs/development/python-modules/vsjetpack/default.nix b/pkgs/development/python-modules/vsjetpack/default.nix
new file mode 100644
index 000000000000..3e57d999ee86
--- /dev/null
+++ b/pkgs/development/python-modules/vsjetpack/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  numpy,
+  rich,
+  scipy,
+  jetpytools,
+  vapoursynth,
+  vapoursynth-akarin,
+  vapoursynth-zip,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "vsjetpack";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Jaded-Encoding-Thaumaturgy";
+    repo = "vs-jetpack";
+    tag = "v${version}";
+    hash = "sha256-AKaZaHvQJRhAfYxGiT7xehjeQEU1P2kAcvXwUrixCCo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    rich
+    scipy
+    jetpytools
+  ];
+
+  propagatedBuildInputs = [
+    # not sure if this works properly
+    vapoursynth-akarin
+    vapoursynth-zip
+  ];
+
+  pythonImportsCheck = [
+    "vstools"
+    "vskernels"
+    "vsexprtools"
+    "vsrgtools"
+    "vsmasktools"
+    "vsaa"
+    "vsscale"
+    "vsdenoise"
+    "vsdehalo"
+    "vsdeband"
+    "vsdeinterlace"
+    "vssource"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    (vapoursynth.withPlugins propagatedBuildInputs)
+  ];
+
+  meta = {
+    description = "Filters, wrappers, and helper functions for filtering video using VapourSynth";
+    homepage = "https://jaded-encoding-thaumaturgy.github.io/vs-jetpack/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dbf174272337..534b562146f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18975,6 +18975,8 @@ self: super: with self; {
 
   vqgan-jax = callPackage ../development/python-modules/vqgan-jax { };
 
+  vsjetpack = callPackage ../development/python-modules/vsjetpack { };
+
   vsts = callPackage ../development/python-modules/vsts { };
 
   vsts-cd-manager = callPackage ../development/python-modules/vsts-cd-manager { };
