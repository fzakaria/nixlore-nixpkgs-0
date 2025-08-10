From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.thingspeak: init at 1.0.0
Date: Sun, 10 Aug 2025 05:13:53 +0000
Message-ID: <432437.patch.75cdc4782e0e@nixpkgs.nixlore.dev>
In-Reply-To: <432437@nixpkgs.nixlore.dev>
References: <432437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432437/commits/75cdc4782e0e4e2675ce0c679f0e06197b13f181
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/thingspeak/default.nix     | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/thingspeak/default.nix

diff --git a/pkgs/development/python-modules/thingspeak/default.nix b/pkgs/development/python-modules/thingspeak/default.nix
new file mode 100644
index 000000000000..ba904072e290
--- /dev/null
+++ b/pkgs/development/python-modules/thingspeak/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  docopt,
+  fetchFromGitHub,
+  poetry-core,
+  pytest-vcr,
+  pytestCheckHook,
+  requests,
+  setuptools,
+  vcrpy,
+}:
+
+buildPythonPackage rec {
+  pname = "thingspeak";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mchwalisz";
+    repo = "thingspeak";
+    tag = "v${version}";
+    hash = "sha256-9YvudzksWp130hkG8WxiX9WHegAVH2TT1vwMbLJ13qE=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "poetry.masonry.api" "poetry.core.masonry.api" \
+      --replace-fail 'requires = ["poetry>=0.12"]' 'requires = ["poetry-core"]'
+  '';
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    docopt
+    requests
+    setuptools
+  ];
+
+  nativeCheckInputs = [
+    pytest-vcr
+    pytestCheckHook
+    vcrpy
+  ];
+
+  disabledTests = [
+    # VCR cassette conflicts with different API keys
+    "test_get_with_key"
+  ];
+
+  pythonImportsCheck = [
+    "thingspeak"
+  ];
+
+  meta = {
+    description = "Client library for the thingspeak.com API";
+    homepage = "https://github.com/mchwalisz/thingspeak";
+    changelog = "https://github.com/mchwalisz/thingspeak/releases/tag/v${version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 009c0093e8fa..13c3ab89674b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17981,6 +17981,8 @@ self: super: with self; {
 
   thinc = callPackage ../development/python-modules/thinc { };
 
+  thingspeak = callPackage ../development/python-modules/thingspeak { };
+
   thinqconnect = callPackage ../development/python-modules/thinqconnect { };
 
   thorlabspm100 = callPackage ../development/python-modules/thorlabspm100 { };
