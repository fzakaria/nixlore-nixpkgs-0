From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.steamloop: init at 1.2.1
Date: Mon, 23 Mar 2026 19:00:52 +0000
Message-ID: <502771.patch.c28115f7849e@nixpkgs.nixlore.dev>
In-Reply-To: <502771@nixpkgs.nixlore.dev>
References: <502771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502771/commits/c28115f7849ea33024262a897307e7f7b2eec2d6
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/steamloop/default.nix      | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/steamloop/default.nix

diff --git a/pkgs/development/python-modules/steamloop/default.nix b/pkgs/development/python-modules/steamloop/default.nix
new file mode 100644
index 000000000000..579e53d9f424
--- /dev/null
+++ b/pkgs/development/python-modules/steamloop/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  orjson,
+  pytest-cov-stub,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "steamloop";
+  version = "1.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "hvaclibs";
+    repo = "steamloop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0uzx1lW34sBWq06dR+ajPZ5VfUSTQHGSB/hoy1fLKLo=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ orjson ];
+
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  pythonImportsCheck = [ "steamloop" ];
+
+  meta = {
+    description = "Local control for choochoo based thermostats";
+    homepage = "https://github.com/hvaclibs/steamloop";
+    changelog = "https://github.com/hvaclibs/steamloop/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 27c448e0e2a7..ad2b0935910e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18533,6 +18533,8 @@ self: super: with self; {
 
   steam = callPackage ../development/python-modules/steam { };
 
+  steamloop = callPackage ../development/python-modules/steamloop { };
+
   steamodd = callPackage ../development/python-modules/steamodd { };
 
   steampy = callPackage ../development/python-modules/steampy { };
