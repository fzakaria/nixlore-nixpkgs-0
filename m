From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] ocamlPackages.raven: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:04 +0000
Message-ID: <445206.patch.d524350418ab@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/d524350418ab2c521b3e4e8b7491531775504602
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/raven/default.nix           | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/default.nix

diff --git a/pkgs/development/ocaml-modules/raven/default.nix b/pkgs/development/ocaml-modules/raven/default.nix
new file mode 100644
index 000000000000..0c16f8b16a1a
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildDunePackage,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "raven";
+  version = "1.0.0_alpha2";
+
+  src = fetchFromGitHub {
+    owner = "raven-ml";
+    repo = "raven";
+    tag = finalAttrs.version;
+    hash = "sha256-8OIlmJ6iaeNj5DnKSvFEBljyMgDj0dh8DCq4esk68Bc=";
+  };
+
+  # remove docs to prevent pulling unnecessary dependencies during check phase
+  postUnpack = ''
+    rm -r $sourceRoot/{book,www}
+  '';
+
+  meta = {
+    description = "Meta package for the Raven ML ecosystem";
+    longDistancePrefix = ''
+      Raven is a comprehensive machine learning ecosystem for OCaml.
+      This meta package installs all Raven components including
+      Nx (tensors), Hugin (plotting), Quill (notebooks),
+      Rune (autodiff), Kaun (neural networks), and Sowilo (computer vision).
+    '';
+    homepage = "https://raven-ml.dev";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index f109780364a2..faff5034c701 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1815,6 +1815,8 @@ let
 
         randomconv = callPackage ../development/ocaml-modules/randomconv { };
 
+        raven = callPackage ../development/ocaml-modules/raven { };
+
         raylib = callPackage ../development/ocaml-modules/raylib { };
 
         raygui = callPackage ../development/ocaml-modules/raylib/raygui.nix { };
