From: "ricmaps" <ricardomapurungajunior@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.xkbcommon: init at 0.1.0
Date: Mon, 10 Aug 2026 18:14:26 +0000
Message-ID: <551222.patch.b82a10be9b87@nixpkgs.nixlore.dev>
In-Reply-To: <551222@nixpkgs.nixlore.dev>
References: <551222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551222/commits/b82a10be9b87a33aaf464916d2172b73f62f9a4c
X-GitHub-Login: ricardomaps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/xkbcommon/default.nix       | 45 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/xkbcommon/default.nix

diff --git a/pkgs/development/ocaml-modules/xkbcommon/default.nix b/pkgs/development/ocaml-modules/xkbcommon/default.nix
new file mode 100644
index 000000000000..3d56643acd7c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/xkbcommon/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  fetchFromGitHub,
+  alcotest,
+  dune-configurator,
+  buildDunePackage,
+  libxkbcommon,
+  pkg-config,
+}:
+buildDunePackage {
+  pname = "xkbcommon";
+  version = "0.1.0";
+
+  src = fetchFromGitHub {
+    owner = "talex5";
+    repo = "xkbcommon";
+    rev = "bcb74feb2a32a41e612ef28c26755181a9ddcff9";
+    hash = "sha256-tyR+X6H7F9U7ylnxoGulmQEe5VANvb0vKqitFT+zxUc=";
+  };
+
+  minimalOCamlVersion = "4.14";
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = [
+    dune-configurator
+    libxkbcommon
+  ];
+
+  checkInputs = [
+    alcotest
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "OCaml bindings to libxkbcommon";
+    homepage = "https://github.com/talex5/xkbcommon";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ricardomaps ];
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 03cd672321f2..c156826214a0 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2295,6 +2295,8 @@ let
 
         xenstore_transport = callPackage ../development/ocaml-modules/xenstore_transport { };
 
+        xkbcommon = callPackage ../development/ocaml-modules/xkbcommon { };
+
         xml-light = callPackage ../development/ocaml-modules/xml-light { };
 
         xmlm = callPackage ../development/ocaml-modules/xmlm { };
