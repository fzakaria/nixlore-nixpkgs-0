From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] ocamlPackages.raven-saga: init at 1.0.0_alpha2
Date: Mon, 22 Sep 2025 11:47:06 +0000
Message-ID: <445206.patch.0ea0474f2720@nixpkgs.nixlore.dev>
In-Reply-To: <445206@nixpkgs.nixlore.dev>
References: <445206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445206/commits/0ea0474f27209780ed1b6b98e12f5835b49244e7
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/raven/saga.nix | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/raven/saga.nix

diff --git a/pkgs/development/ocaml-modules/raven/saga.nix b/pkgs/development/ocaml-modules/raven/saga.nix
new file mode 100644
index 000000000000..c58840f0ebe6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/raven/saga.nix
@@ -0,0 +1,38 @@
+{
+  buildDunePackage,
+  alcotest,
+  raven,
+  raven-nx,
+  re,
+  uucp,
+  uutf,
+  yojson,
+}:
+
+buildDunePackage {
+  pname = "saga";
+
+  inherit (raven) version src postUnpack;
+
+  propagatedBuildInputs = [
+    raven-nx
+    re
+    uucp
+    uutf
+    yojson
+  ];
+
+  doCheck = true;
+
+  checkInputs = [
+    alcotest
+  ];
+
+  meta = raven.meta // {
+    description = "Text processing and NLP extensions for Nx";
+    longDescription = ''
+      Text processing library that extends Nx with natural language processing capabilities.
+      Provides tokenization, encoding, and text manipulation functionality compatible with the Nx tensor library.
+    '';
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 2ce3bf4061ec..59ae17f7ebc7 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1819,6 +1819,8 @@ let
 
         raven-nx = callPackage ../development/ocaml-modules/raven/nx.nix { };
 
+        raven-saga = callPackage ../development/ocaml-modules/raven/saga.nix { };
+
         raylib = callPackage ../development/ocaml-modules/raylib { };
 
         raygui = callPackage ../development/ocaml-modules/raylib/raygui.nix { };
