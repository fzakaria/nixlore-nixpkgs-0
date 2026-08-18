From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.cmdliner-stdlib: init at 1.0.1
Date: Tue, 18 Aug 2026 11:39:29 +0000
Message-ID: <553886.patch.dafb1126315d@nixpkgs.nixlore.dev>
In-Reply-To: <553886@nixpkgs.nixlore.dev>
References: <553886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553886/commits/dafb1126315db50d176d963f85b1c8f8e824791a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/cmdliner-stdlib/default.nix | 30 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix

diff --git a/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix b/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix
new file mode 100644
index 000000000000..88db8967f814
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cmdliner-stdlib/default.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchurl,
+  buildDunePackage,
+  cmdliner,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "cmdliner-stdlib";
+  version = "1.0.1";
+
+  minimalOCamlVersion = "4.08";
+
+  src = fetchurl {
+    url = "https://github.com/mirage/cmdliner-stdlib/releases/download/${finalAttrs.version}/cmdliner-stdlib-${finalAttrs.version}.tbz";
+    hash = "sha256-GbW5Y8Ibb+mNL2LkBOU2EcO8x7r1OO/QH1mO+Sgleq4=";
+  };
+
+  propagatedBuildInputs = [ cmdliner ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Collection of cmdliner terms to control OCaml runtime parameters";
+    homepage = "https://github.com/mirage/cmdliner-stdlib";
+    changelog = "https://raw.githubusercontent.com/mirage/cmdliner-stdlib/${finalAttrs.version}/CHANGES.md";
+    license = lib.licenses.isc;
+    maintainers = [ lib.maintainers.stepbrobd ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 86a37fa7922e..a2eb5f0efbd4 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -271,6 +271,8 @@ let
 
         cmdliner = callPackage ../development/ocaml-modules/cmdliner { };
 
+        cmdliner-stdlib = callPackage ../development/ocaml-modules/cmdliner-stdlib { };
+
         cmdliner_1_0 = cmdliner.override { version = "1.0.4"; };
 
         cmdliner_1 = cmdliner.override { version = "1.3.0"; };
