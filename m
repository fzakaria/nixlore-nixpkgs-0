From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pretty-midi: init at 0.2.11.post0
Date: Sat, 21 Nov 2026 12:43:12 +0000
Message-ID: <591270.patch.3dec58525765@nixpkgs.nixlore.dev>
In-Reply-To: <591270@nixpkgs.nixlore.dev>
References: <591270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591270/commits/3dec585257651a5d2018308d907c0ca4d5882c92
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pretty-midi/default.nix    | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/pretty-midi/default.nix

diff --git a/pkgs/development/python-modules/pretty-midi/default.nix b/pkgs/development/python-modules/pretty-midi/default.nix
new file mode 100644
index 000000000000..70c3eab3db76
--- /dev/null
+++ b/pkgs/development/python-modules/pretty-midi/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  numpy,
+  mido,
+  six,
+  importlib-resources,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pretty-midi";
+  version = "0.2.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "craffel";
+    repo = "pretty-midi";
+    tag = finalAttrs.version;
+    hash = "sha256-hkhthjTLWVVMHEhWi63rh6hAOZZ6fVMwbBhYvC9xXc8=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+    mido
+    six
+    importlib-resources
+  ];
+
+  meta = {
+    description = "Functions and classes for handling MIDI data conveniently";
+    homepage = "https://github.com/craffel/pretty-midi/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ astro ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c14af3d24d3f..8da3de49a22c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14236,6 +14236,8 @@ self: super: with self; {
 
   pretty-errors = callPackage ../development/python-modules/pretty-errors { };
 
+  pretty-midi = callPackage ../development/python-modules/pretty-midi { };
+
   prettytable = callPackage ../development/python-modules/prettytable { };
 
   price-parser = callPackage ../development/python-modules/price-parser { };
