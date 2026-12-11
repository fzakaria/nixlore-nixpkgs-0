From: "proitheus" <me@mail.proitheus.top>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ankiAddons.field-reporter: init
Date: Fri, 11 Dec 2026 05:36:39 +0000
Message-ID: <600636.patch.67ee5217dc18@nixpkgs.nixlore.dev>
In-Reply-To: <600636@nixpkgs.nixlore.dev>
References: <600636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600636/commits/67ee5217dc1837018530706ca69cf3b720a65c51
X-GitHub-Login: proItheus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211053639.tK8vzTK2ZgKA3fIaWZvAKR-iyMuY9_KWrXryMM88KCQ@z>

Previously AutoOrder, automate various commonly language learning/mining related Anki related tasks. As mentioned in various famous language learning guides like TheMoeWay.

Used a newer fork as original repo is not compatible with modern anki.
---
 pkgs/by-name/an/anki/addons/default.nix       |  2 ++
 .../an/anki/addons/field-reporter/default.nix | 32 +++++++++++++++++++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/an/anki/addons/field-reporter/default.nix

diff --git a/pkgs/by-name/an/anki/addons/default.nix b/pkgs/by-name/an/anki/addons/default.nix
index 68cda18fc101..f83706e227b1 100644
--- a/pkgs/by-name/an/anki/addons/default.nix
+++ b/pkgs/by-name/an/anki/addons/default.nix
@@ -14,6 +14,8 @@
 
   crowdanki = callPackage ./crowdanki { };
 
+  field-reporter = callPackage ./field-reporter { };
+
   fsrs4anki-helper = callPackage ./fsrs4anki-helper { };
 
   image-occlusion-enhanced = callPackage ./image-occlusion-enhanced { };
diff --git a/pkgs/by-name/an/anki/addons/field-reporter/default.nix b/pkgs/by-name/an/anki/addons/field-reporter/default.nix
new file mode 100644
index 000000000000..7bb5871b5e28
--- /dev/null
+++ b/pkgs/by-name/an/anki/addons/field-reporter/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  fetchFromGitHub,
+  anki-utils,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "field-reporter";
+  version = "0-unstable-2026-01-12";
+  src = fetchFromGitHub {
+    owner = "L-M-Sherlock";
+    repo = "FieldReporter";
+    rev = "429704e05cedc01af322cc04e189428ab08fcb95";
+    sha256 = "AaZ9+2B5jQ0QnJIoZfTpY6k+zALP8PKfGpFGsiNlJp0=";
+  };
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Various commonly manually handled Anki language learning/mining related tasks automated (previously auto reorder)";
+    longDescription = ''
+      The default addon config will not work correctly! See https://github.com/L-M-Sherlock/FieldReporter/blob/master/config.md for config options
+
+      This uses a newer fork, the original repo is incompatible with current anki.
+    '';
+    homepage = "https://github.com/KamWithK/FieldReporter";
+    license = lib.licenses.unfree; # no clear license
+    maintainers = with lib.maintainers; [ proitheus ];
+  };
+})
