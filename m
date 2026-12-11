From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ankiAddons.field-reporter: init
Date: Fri, 11 Dec 2026 05:36:39 +0000
Message-ID: <600636.patch.9e69c99ffded@nixpkgs.nixlore.dev>
In-Reply-To: <600636@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636/commits/9e69c99ffdedaf4dc80ddd463b32947ff3e6325b
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211053639.07vTKa268R2LU5AmBln0kSOHTTcQg7QkqaBoS5csRJM@z>

Previously AutoOrder, automate various commonly language learning/mining related Anki related tasks. As mentioned in various famous language learning guides like TheMoeWay.
---
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 .../an/anki/addons/field-reporter/default.nix | 28 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/field-reporter/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 7aadfabde19d..73b5098b7b8c 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -10,6 +10,8 @@
 
   anki-quizlet-importer-extended = callPackage ./anki-quizlet-importer-extended { };
 
+  field-reporter = callPackage ./field-reporter { };
+
   fsrs4anki-helper = callPackage ./fsrs4anki-helper { };
 
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
diff --git a/pkgs/by-name/an/anki/addons/field-reporter/default.nix b/pkgs/by-name/an/anki/addons/field-reporter/default.nix
new file mode 100644
index 000000000000..a845704141a5
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/field-reporter/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  anki-utils,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "field-reporter";
+  version = "0-unstable-2022-07-23";
+  src = fetchFromGitHub {
+    owner = "KamWithK";
+    repo = "FieldReporter";
+    rev = "10ebe8ccf6c20f8c41772f70dc9add2d33c54d4f";
+    sha256 = "5/cEv5f50/TYc+AnR0c+dVoNZkFhPKAHSgeyYhOapwM=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Various commonly manually handled Anki language learning/mining related tasks automated (previously auto reorder)";
+    longDescription = "The default addon config will not work correctly! See https://github.com/KamWithK/FieldReporter/blob/master/config.md for config options";
+    homepage = "https://github.com/KamWithK/FieldReporter";
+    license = lib.licenses.unfree; # no clear license
+    maintainers = with lib.maintainers; [ proitheus ];
+  };
+})
