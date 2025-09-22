From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] ocamlPackages.raven-sowilo: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:12 +0000
Message-ID: <445206.patch.f21beab255fc@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/f21beab255fcc611fb3c91ebcb73149dd394231f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/raven/sowilo.nix            | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/sowilo.nix

diff --git a/pkgs/development/ocaml-modules/raven/sowilo.nix b/pkgs/development/ocaml-modules/raven/sowilo.nix
new file mode 100644
index 000000000000..90703699a8f8
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/sowilo.nix
@@ -0,0 +1,30 @@
+{
+  buildDunePackage,
+  alcotest,
+  raven,
+  raven-rune,
+}:
+
+buildDunePackage {
+  pname = "sowilo";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    raven-rune
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = raven.meta // {
+    description = "Computer vision extensions for Rune";
+    longDescription = ''
+      Computer vision operations and algorithms built on top of the Rune library.
+      Provides image processing, feature extraction, and other vision-related functionality.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 3a41d88191fb..34fc033cbd96 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1829,6 +1829,8 @@ let
 
         raven-saga = callPackage ../development/ocaml-modules/raven/saga.nix { };
 
+        raven-sowilo = callPackage ../development/ocaml-modules/raven/sowilo.nix { };
+
         raven-talon = callPackage ../development/ocaml-modules/raven/talon.nix { };
 
         raylib = callPackage ../development/ocaml-modules/raylib { };
