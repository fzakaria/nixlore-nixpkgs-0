From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] ocamlPackages.mirage-kv-mem: init at 4.0.1
Date: Fri, 04 Sep 2026 14:59:03 +0000
Message-ID: <559923.patch.e01c5432dd30@nixpkgs.nixlore.dev>
In-Reply-To: <559923@nixpkgs.nixlore.dev>
References: <559923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559923/commits/e01c5432dd30c6933f9bc5b5547a4530a6c524c2
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/mirage-kv-mem/default.nix   | 42 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/mirage-kv-mem/default.nix

diff --git a/pkgs/development/ocaml-modules/mirage-kv-mem/default.nix b/pkgs/development/ocaml-modules/mirage-kv-mem/default.nix
new file mode 100644
index 000000000000..9c5fcb5e642c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/mirage-kv-mem/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  alcotest,
+  fmt,
+  mirage-kv,
+  mirage-ptime,
+  optint,
+  ptime,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "mirage-kv-mem";
+  version = "4.0.1";
+
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/mirage/mirage-kv-mem/releases/download/v${finalAttrs.version}/mirage-kv-mem-${finalAttrs.version}.tbz";
+    hash = "sha256-e5YRhYg3KO5LwFmi1JvnqlF3moeAkOa+MfKQPIqeXlE=";
+  };
+
+  propagatedBuildInputs = [
+    fmt
+    mirage-kv
+    mirage-ptime
+    optint
+    ptime
+  ];
+
+  doCheck = true;
+  checkInputs = [ alcotest ];
+
+  meta = {
+    description = "MirageOS key-value store implementation in memory, not persistent";
+    homepage = "https://github.com/mirage/mirage-kv-mem";
+    changelog = "https://github.com/mirage/mirage-kv-mem/blob/v${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 59c53b065318..89a59bb53bcf 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1348,6 +1348,8 @@ let
 
         mirage-kv = callPackage ../development/ocaml-modules/mirage-kv { };
 
+        mirage-kv-mem = callPackage ../development/ocaml-modules/mirage-kv-mem { };
+
         mirage-logs = callPackage ../development/ocaml-modules/mirage-logs { };
 
         mirage-mtime = callPackage ../development/ocaml-modules/mirage-mtime { };
