From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.mediawiki-langcodes: init at 0.2.18
Date: Mon, 08 Sep 2025 15:53:41 +0000
Message-ID: <441239.patch.595e53600f23@nixpkgs.nixlore.dev>
In-Reply-To: <441239@nixpkgs.nixlore.dev>
References: <441239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441239/commits/595e53600f236ad10383884c700ddedcaca59e08
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mediawiki-langcodes/default.nix           | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/mediawiki-langcodes/default.nix

diff --git a/pkgs/development/python-modules/mediawiki-langcodes/default.nix b/pkgs/development/python-modules/mediawiki-langcodes/default.nix
new file mode 100644
index 000000000000..16de76c82d79
--- /dev/null
+++ b/pkgs/development/python-modules/mediawiki-langcodes/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  setuptools,
+  fetchPypi,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mediawiki-langcodes";
+  version = "0.2.18";
+  pyproject = true;
+
+  # Using fetchPypi instead of fetching from source for technical reason.
+  # It required Internet and Python scripts to build the database.
+  src = fetchPypi {
+    pname = "mediawiki_langcodes";
+    inherit (finalAttrs) version;
+    hash = "sha256-9wHlISFD2Pc4qA+kAGR2yRXRby6NGkQRTOoamaoFCxU=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "mediawiki_langcodes" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Convert MediaWiki language names and language codes";
+    homepage = "https://github.com/xxyzz/mediawiki_langcodes";
+    changelog = "https://github.com/xxyzz/mediawiki_langcodes/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ theobori ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d1d597dc0282..789a5c0da8ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9687,6 +9687,8 @@ self: super: with self; {
 
   mediapy = callPackage ../development/python-modules/mediapy { };
 
+  mediawiki-langcodes = callPackage ../development/python-modules/mediawiki-langcodes { };
+
   medpy = callPackage ../development/python-modules/medpy { };
 
   medvol = callPackage ../development/python-modules/medvol { };
