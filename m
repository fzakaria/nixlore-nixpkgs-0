From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ocamlPackages.thumper: init at 0.1.0
Date: Tue, 10 Nov 2026 14:36:31 +0000
Message-ID: <586157.patch.a4f77c5927dc@nixpkgs.nixlore.dev>
In-Reply-To: <586157@nixpkgs.nixlore.dev>
References: <586157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586157/commits/a4f77c5927dcf28445bd6b2004d86522078cffcd
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/thumper/default.nix         | 35 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/thumper/default.nix

diff --git a/pkgs/development/ocaml-modules/thumper/default.nix b/pkgs/development/ocaml-modules/thumper/default.nix
new file mode 100644
index 000000000000..b439e562e839
--- /dev/null
+++ b/pkgs/development/ocaml-modules/thumper/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  fetchzip,
+  buildDunePackage,
+  windtrap,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "thumper";
+  version = "0.1.0";
+
+  src = fetchzip {
+    url = "https://github.com/invariant-hq/thumper/releases/download/v0.1.0/thumper-${finalAttrs.version}.tbz";
+    hash = "sha256-MGmVyfsTktEGXJyejaXBoz80lNQHVI8aqOzku1t9ntM=";
+  };
+
+  minimalOCamlVersion = "5.2";
+
+  checkInputs = [
+    windtrap
+  ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Benchmark regression tests for OCaml";
+    license = lib.licenses.isc;
+    homepage = "https://github.com/invariant-hq/thumper";
+    changelog = "https://raw.githubusercontent.com/invariant-hq/thumper/refs/tags/${finalAttrs.version}/CHANGES.md";
+    maintainers = with lib.maintainers; [
+      toastal
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index a5cb126c6e60..0ffe99ba7336 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2173,6 +2173,8 @@ let
 
         thread-table = callPackage ../development/ocaml-modules/thread-table { };
 
+        thumper = callPackage ../development/ocaml-modules/thumper { };
+
         timed = callPackage ../development/ocaml-modules/timed { };
 
         timedesc = callPackage ../development/ocaml-modules/timedesc { };
