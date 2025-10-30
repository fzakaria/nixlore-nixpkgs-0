From: "Matthias Riegel" <service-github@verriegelt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.dfir_ntfs: init at 1.1.19
Date: Thu, 30 Oct 2025 12:30:33 +0000
Message-ID: <456982.patch.274c4e7b0445@nixpkgs.nixlore.dev>
In-Reply-To: <456982@nixpkgs.nixlore.dev>
References: <456982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456982/commits/274c4e7b0445d56a850932bb6c18698a338f0e59
X-GitHub-Login: Kyubai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dfir_ntfs/default.nix      | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/dfir_ntfs/default.nix

diff --git a/pkgs/development/python-modules/dfir_ntfs/default.nix b/pkgs/development/python-modules/dfir_ntfs/default.nix
new file mode 100644
index 000000000000..28014bd95854
--- /dev/null
+++ b/pkgs/development/python-modules/dfir_ntfs/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "dfir-ntfs";
+  version = "1.1.19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "msuhanov";
+    repo = "dfir_ntfs";
+    tag = finalAttrs.version;
+    hash = "sha256-iZd8qFLm77Fv8iUAB5M75u9a3SSBHqUEtZ8CPq8g7Ps=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # vsc_mount requires llfuse, which was removed from nixpkgs
+  # https://github.com/msuhanov/dfir_ntfs/issues/15
+  postInstall = ''
+    rm $out/bin/vsc_mount
+  '';
+
+  meta = {
+    description = "NTFS/FAT parser for digital forensics & incident response";
+    homepage = "https://github.com/msuhanov/dfir_ntfs";
+    changelog = "https://github.com/msuhanov/dfir_ntfs/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ kyubai ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 224d59140f13..30fea088c27b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4436,6 +4436,8 @@ self: super: with self; {
 
   dfdiskcache = callPackage ../development/python-modules/dfdiskcache { };
 
+  dfir-ntfs = callPackage ../development/python-modules/dfir_ntfs { };
+
   dftd4 = callPackage ../by-name/df/dftd4/python.nix {
     inherit (pkgs) dftd4;
   };
