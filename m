From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vacuum-map-parser-xiaomi: init at 0.1.4
Date: Mon, 19 Oct 2026 11:58:44 +0000
Message-ID: <575974.patch.188a5e7e4729@nixpkgs.nixlore.dev>
In-Reply-To: <575974@nixpkgs.nixlore.dev>
References: <575974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575974/commits/188a5e7e47290f950bf38099080749efbe0299ab
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vacuum-map-parser-xiaomi/default.nix      | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/vacuum-map-parser-xiaomi/default.nix

diff --git a/pkgs/development/python-modules/vacuum-map-parser-xiaomi/default.nix b/pkgs/development/python-modules/vacuum-map-parser-xiaomi/default.nix
new file mode 100644
index 000000000000..a1c318abfd21
--- /dev/null
+++ b/pkgs/development/python-modules/vacuum-map-parser-xiaomi/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+  pillow,
+  pycryptodome,
+  vacuum-map-parser-base,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "vacuum-map-parser-xiaomi";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aronkahrs-us";
+    repo = "Python-package-vacuum-map-parser-xiaomi";
+    tag = finalAttrs.version;
+    hash = "sha256-ZZvmi7l7/hn8/xcccAA0lEE1F7Eic247lREvffQ34SA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    pillow
+    pycryptodome
+    vacuum-map-parser-base
+  ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "vacuum_map_parser_xiaomi" ];
+
+  meta = {
+    description = "Functionalities for Xiaomi vacuum map parsing";
+    homepage = "https://github.com/aronkahrs-us/Python-package-vacuum-map-parser-xiaomi";
+    changelog = "https://github.com/aronkahrs-us/Python-package-vacuum-map-parser-xiaomi/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ charludo ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caef2cbfdbd..570f812a843e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22244,6 +22244,8 @@ self: super: with self; {
     callPackage ../development/python-modules/vacuum-map-parser-roborock
       { };
 
+  vacuum-map-parser-xiaomi = callPackage ../development/python-modules/vacuum-map-parser-xiaomi { };
+
   valhallaapi = callPackage ../development/python-modules/valhallaapi { };
 
   validate-email = callPackage ../development/python-modules/validate-email { };
