From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.eurotronic-cometblue-ha: init at 1.4.0
Date: Sun, 10 May 2026 05:26:50 +0000
Message-ID: <518585.patch.29df146b4e8d@nixpkgs.nixlore.dev>
In-Reply-To: <518585@nixpkgs.nixlore.dev>
References: <518585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518585/commits/29df146b4e8dc0cfcb376edfeac2be6e1f518fb4
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eurotronic-cometblue-ha/default.nix       | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix

diff --git a/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix b/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
new file mode 100644
index 000000000000..ad6b99a36788
--- /dev/null
+++ b/pkgs/development/python-modules/eurotronic-cometblue-ha/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pdm-backend,
+  bleak,
+  bleak-retry-connector,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "eurotronic-cometblue-ha";
+  version = "1.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rikroe";
+    repo = "eurotronic-cometblue";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-j3UuN0Cmb2mOo3QGqy0wu19+vRyMahclXKyka2Vy10w=";
+  };
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+  ];
+
+  # Tests require a real Bluetooth Comet Blue device.
+  doCheck = false;
+
+  pythonImportsCheck = [ "eurotronic_cometblue_ha" ];
+
+  meta = {
+    description = "Python client for Eurotronic GmbH BLE Comet (and rebranded) Radiator TRVs";
+    homepage = "https://github.com/rikroe/eurotronic-cometblue";
+    changelog = "https://github.com/rikroe/eurotronic-cometblue/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6764c6b7795e..9c8c4ff95139 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5184,6 +5184,8 @@ self: super: with self; {
 
   euporie = callPackage ../development/python-modules/euporie { };
 
+  eurotronic-cometblue-ha = callPackage ../development/python-modules/eurotronic-cometblue-ha { };
+
   eval-type-backport = callPackage ../development/python-modules/eval-type-backport { };
 
   evaluate = callPackage ../development/python-modules/evaluate { };
