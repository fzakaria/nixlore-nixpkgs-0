From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.toon-format: init at 1.2.0
Date: Sat, 14 Nov 2026 09:30:45 +0000
Message-ID: <588044.patch.fbaed0710fce@nixpkgs.nixlore.dev>
In-Reply-To: <588044@nixpkgs.nixlore.dev>
References: <588044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588044/commits/fbaed0710fce930663b2e7eb4934e16949bf71fb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Community-driven Python implementation of TOON

https://github.com/toon-format/toon-python
---
 .../python-modules/toon-format/default.nix    | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/toon-format/default.nix

diff --git a/pkgs/development/python-modules/toon-format/default.nix b/pkgs/development/python-modules/toon-format/default.nix
new file mode 100644
index 000000000000..2c06f76a0c8f
--- /dev/null
+++ b/pkgs/development/python-modules/toon-format/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hypothesis,
+  nix-update-script,
+  pydantic,
+  pytestCheckHook,
+  uv-build,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "toon-format";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "toon-format";
+    repo = "toon-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-HLLTAk+zVyFi48+8TKFeznAwdFJ6ys1BQKj6gtg0fQw=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "uv_build>=0.12.20,<0.13" "uv_build"
+  '';
+
+  build-system = [ uv-build ];
+
+  optional-dependencies = {
+    pydantic = [ pydantic ];
+  };
+
+  nativeCheckInputs = [
+    hypothesis
+    pytestCheckHook
+  ]
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
+
+  pythonImportsCheck = [ "toon_format" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Community-driven Python implementation of TOON";
+    homepage = "https://github.com/toon-format/toon-python";
+    changelog = "https://github.com/toon-format/toon-python/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62029174486c..70a9bcffa196 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21151,6 +21151,8 @@ self: super: with self; {
 
   toolz = callPackage ../development/python-modules/toolz { };
 
+  toon-format = callPackage ../development/python-modules/toon-format { };
+
   toonapi = callPackage ../development/python-modules/toonapi { };
 
   toposort = callPackage ../development/python-modules/toposort { };
