From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.vapoursynth-havsfunc: 33.0.0
Date: Fri, 02 Aug 2024 19:11:44 +0000
Message-ID: <331833.patch.f954c01843c5@nixpkgs.nixlore.dev>
In-Reply-To: <331833@nixpkgs.nixlore.dev>
References: <331833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331833/commits/f954c01843c574315b7f38ec5d55ef3333c38100
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vapoursynth-havsfunc/default.nix          | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/vapoursynth-havsfunc/default.nix

diff --git a/pkgs/development/python-modules/vapoursynth-havsfunc/default.nix b/pkgs/development/python-modules/vapoursynth-havsfunc/default.nix
new file mode 100644
index 000000000000..1a3b5616c540
--- /dev/null
+++ b/pkgs/development/python-modules/vapoursynth-havsfunc/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  vapoursynth,
+  vsjetpack,
+}:
+
+buildPythonPackage {
+  pname = "havsfunc";
+  version = "33-unstable-2025-06-1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "HomeOfVapourSynthEvolution";
+    repo = "havsfunc";
+    rev = "aa79ebc9eb5517a3a76a74caa98a9d41993ac39b";
+    hash = "sha256-HI9TeWQT8JBYdLLJC5eQmaDORO5CZRsZfF+GjKldhTc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    vapoursynth
+    vsjetpack
+  ];
+
+  pythonRelaxDeps = [ "vapoursynth" ];
+
+  meta = {
+    description = "Holy's ported AviSynth functions for VapourSynth";
+    homepage = "https://github.com/HomeOfVapourSynthEvolution/havsfunc";
+    changelog = "https://github.com/HomeOfVapourSynthEvolution/havsfunc/releases";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ sigmanificient ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 534b562146f3..dde4c137917f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18837,6 +18837,8 @@ self: super: with self; {
 
   vapoursynth = callPackage ../development/python-modules/vapoursynth { inherit (pkgs) vapoursynth; };
 
+  vapoursynth-havsfunc = callPackage ../development/python-modules/vapoursynth-havsfunc { };
+
   variants = callPackage ../development/python-modules/variants { };
 
   varint = callPackage ../development/python-modules/varint { };
