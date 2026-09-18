From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyregrws: init at 1.0.0
Date: Fri, 18 Sep 2026 17:44:53 +0000
Message-ID: <564663.patch.8fb418b5810b@nixpkgs.nixlore.dev>
In-Reply-To: <564663@nixpkgs.nixlore.dev>
References: <564663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564663/commits/8fb418b5810b053834735f418a0a5dff2067fce9
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyregrws/default.nix       | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyregrws/default.nix

diff --git a/pkgs/development/python-modules/pyregrws/default.nix b/pkgs/development/python-modules/pyregrws/default.nix
new file mode 100644
index 000000000000..cf94ef792f08
--- /dev/null
+++ b/pkgs/development/python-modules/pyregrws/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+
+  # dependencies
+  requests,
+  pydantic,
+  pydantic-xml,
+  pydantic-settings,
+  certifi,
+
+  # check inputs
+  pytestCheckHook,
+  pytest-xdist,
+  xmldiff,
+  lxml,
+  pytest-cov-stub,
+  responses,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyregrws";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jsenecal";
+    repo = "pyregrws";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GAiFT8/aGAjClB2qzWoOiZKGRRkkjNAkQivAjw4QwBk=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'uv_build>=0.9.0,<0.10.0' 'uv_build>=0.9.0'
+  '';
+
+  build-system = [ uv-build ];
+
+  dependencies = [
+    requests
+    pydantic
+    pydantic-xml
+    pydantic-settings
+    certifi
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-xdist
+    xmldiff
+    lxml
+    pytest-cov-stub
+    responses
+  ];
+
+  pythonImportsCheck = [ "regrws" ];
+
+  meta = {
+    description = "Python library to retrieve and modify records within ARIN's database through their Reg-RWS service";
+    homepage = "https://github.com/jsenecal/pyregrws";
+    changelog = "https://github.com/jsenecal/pyregrws/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 38c9e74c71e9..519e2481a7fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16002,6 +16002,8 @@ self: super: with self; {
 
   pyregion = callPackage ../development/python-modules/pyregion { };
 
+  pyregrws = callPackage ../development/python-modules/pyregrws { };
+
   pyrender = callPackage ../development/python-modules/pyrender {
     inherit (pkgs) mesa;
   };
