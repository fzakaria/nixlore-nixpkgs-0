From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.specialized-turbo: init at 0.8.2
Date: Wed, 26 Aug 2026 23:18:36 +0000
Message-ID: <556855.patch.3ffbd65bcaf0@nixpkgs.nixlore.dev>
In-Reply-To: <556855@nixpkgs.nixlore.dev>
References: <556855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556855/commits/3ffbd65bcaf0ff4ce3c0d942b9f8681383203225
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../specialized-turbo/default.nix             | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/specialized-turbo/default.nix

diff --git a/pkgs/development/python-modules/specialized-turbo/default.nix b/pkgs/development/python-modules/specialized-turbo/default.nix
new file mode 100644
index 000000000000..0eb7f75cae11
--- /dev/null
+++ b/pkgs/development/python-modules/specialized-turbo/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  bleak,
+  buildPythonPackage,
+  cryptography,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "specialized-turbo";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "JamieMagee";
+    repo = "specialized-turbo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ey9XQocBDJDNenCnJ2iz4jcJ5cB+BiTt0ngvOX6PKik=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    bleak
+    cryptography
+  ];
+
+  optional-dependencies = {
+    cloud = [ httpx ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cloud;
+
+  pythonImportsCheck = [ "specialized_turbo" ];
+
+  meta = {
+    description = "Python library for communicating with Specialized Turbo e-bikes over Bluetooth Low Energy";
+    homepage = "https://github.com/JamieMagee/specialized-turbo";
+    changelog = "https://github.com/JamieMagee/specialized-turbo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b7806b29ca1..b86c00ad643b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19438,6 +19438,8 @@ self: super: with self; {
 
   specfile = callPackage ../development/python-modules/specfile { };
 
+  specialized-turbo = callPackage ../development/python-modules/specialized-turbo { };
+
   spectra = callPackage ../development/python-modules/spectra { };
 
   spectral-cube = callPackage ../development/python-modules/spectral-cube { };
