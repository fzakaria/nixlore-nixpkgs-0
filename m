From: "sgomezsal" <sgomezsalazar7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python312Packages.tcia-utils: init at 3.2.1
Date: Mon, 16 Mar 2026 21:58:16 +0000
Message-ID: <500528.patch.9727939258f4@nixpkgs.nixlore.dev>
In-Reply-To: <500528@nixpkgs.nixlore.dev>
References: <500528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500528/commits/9727939258f4912d64e0c50a579c2721a07435d9
X-GitHub-Login: xesxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tcia-utils/default.nix     | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/tcia-utils/default.nix

diff --git a/pkgs/development/python-modules/tcia-utils/default.nix b/pkgs/development/python-modules/tcia-utils/default.nix
new file mode 100644
index 000000000000..71ee5c7821de
--- /dev/null
+++ b/pkgs/development/python-modules/tcia-utils/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  beautifulsoup4,
+  ipython,
+  pandas,
+  plotly,
+  requests,
+  tqdm,
+  unidecode,
+  hatchling,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "tcia-utils";
+  version = "3.2.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kirbyju";
+    repo = "tcia_utils";
+    rev = "9ff8a409df9daaa3f9bc28f0a951d7f6fcb90160"; # Corresponds to v3.2.1
+    hash = "sha256-IW6rxlmRj7RW3hM7aZR+BuqboDzp+2R2ObGwAhOxMPM=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    ipython
+    pandas
+    plotly
+    requests
+    tqdm
+    unidecode
+  ];
+
+  pythonRemoveDeps = [ "bs4" ];
+
+  # Tests require network access to TCIA API and specific credentials
+  doCheck = false;
+
+  pythonImportsCheck = [ "tcia_utils" ];
+
+  meta = {
+    description = "Python utilities for interacting with The Cancer Imaging Archive (TCIA)";
+    homepage = "https://github.com/kirbyju/tcia_utils";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ sgomezsal ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9a84b34e2e7a..82735b19d6f5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18697,6 +18697,8 @@ self: super: with self; {
 
   tccbox = callPackage ../development/python-modules/tccbox { };
 
+  tcia-utils = callPackage ../development/python-modules/tcia-utils { };
+
   tcolorpy = callPackage ../development/python-modules/tcolorpy { };
 
   tcxfile = callPackage ../development/python-modules/tcxfile { };
