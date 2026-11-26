From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.powersensor-local: init at 2.4.1
Date: Thu, 26 Nov 2026 19:49:42 +0000
Message-ID: <593793.patch.87ba64746746@nixpkgs.nixlore.dev>
In-Reply-To: <593793@nixpkgs.nixlore.dev>
References: <593793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593793/commits/87ba64746746880091fbbcf5f47d334d273f2597
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../powersensor-local/default.nix             | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/powersensor-local/default.nix

diff --git a/pkgs/development/python-modules/powersensor-local/default.nix b/pkgs/development/python-modules/powersensor-local/default.nix
new file mode 100644
index 000000000000..8c21e50486a4
--- /dev/null
+++ b/pkgs/development/python-modules/powersensor-local/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  zeroconf,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "powersensor-local";
+  version = "2.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "DiUS";
+    repo = "python-powersensor_local";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Rd9xGq+lo/PoxbXOgPSJL2weWj1SWcpXi6OG8SchZ+w=";
+  };
+
+  build-system = [ hatchling ];
+
+  optional-dependencies = {
+    zeroconf = [ zeroconf ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.zeroconf;
+
+  pythonImportsCheck = [ "powersensor_local" ];
+
+  meta = {
+    description = "Network-local interface for Powersensor devices";
+    homepage = "https://github.com/DiUS/python-powersensor_local";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..93162d6d7bfa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14186,6 +14186,8 @@ self: super: with self; {
 
   powerline-mem-segment = callPackage ../development/python-modules/powerline-mem-segment { };
 
+  powersensor-local = callPackage ../development/python-modules/powersensor-local { };
+
   pox = callPackage ../development/python-modules/pox { };
 
   poyo = callPackage ../development/python-modules/poyo { };
