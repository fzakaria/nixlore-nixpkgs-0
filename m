From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] ocamlPackages.raven-kaun: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:11 +0000
Message-ID: <445206.patch.4ae135d157e9@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/4ae135d157e982d1b811c9751d7b86f2ed93a209
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/raven/kaun.nix | 45 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/kaun.nix

diff --git a/pkgs/development/ocaml-modules/raven/kaun.nix b/pkgs/development/ocaml-modules/raven/kaun.nix
new file mode 100644
index 000000000000..9a704cd10ec3
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/kaun.nix
@@ -0,0 +1,45 @@
+{
+  buildDunePackage,
+  alcotest,
+  domainslib,
+  raven,
+  raven-nx-datasets,
+  raven-rune,
+  raven-saga,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "kaun";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    domainslib
+    raven-nx-datasets
+    raven-rune
+    raven-saga
+    yojson
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+  ];
+
+  # delete tests that require internet connection
+  preCheck = ''
+    rm -r kaun/test/{bert,gpt2}
+  '';
+
+  meta = raven.meta // {
+    description = "Flax-inspired neural network library for OCaml";
+    longDescription = ''
+      Kaun brings modern deep learning to OCaml with a flexible,
+      type-safe API for building and training neural networks.
+      It leverages Rune for automatic differentiation and computation graph optimization
+      while maintaining OCaml's functional programming advantages.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 034b528d54fc..3a41d88191fb 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1819,6 +1819,8 @@ let
 
         raven-hugin = callPackage ../development/ocaml-modules/raven/hugin.nix { };
 
+        raven-kaun = callPackage ../development/ocaml-modules/raven/kaun.nix { };
+
         raven-nx = callPackage ../development/ocaml-modules/raven/nx.nix { };
 
         raven-nx-datasets = callPackage ../development/ocaml-modules/raven/nx-datasets.nix { };
