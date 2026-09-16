From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] ocamlPackages.jws: init at 0.0.2
Date: Wed, 16 Sep 2026 23:01:08 +0000
Message-ID: <564045.patch.112fd11b21ab@nixpkgs.nixlore.dev>
In-Reply-To: <564045@nixpkgs.nixlore.dev>
References: <564045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564045/commits/112fd11b21abbd75a765021bab0fba5c5ca59ae5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/jws/default.nix | 44 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/jws/default.nix

diff --git a/pkgs/development/ocaml-modules/jws/default.nix b/pkgs/development/ocaml-modules/jws/default.nix
new file mode 100644
index 000000000000..6e574b80dc7c
--- /dev/null
+++ b/pkgs/development/ocaml-modules/jws/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildDunePackage,
+  fetchurl,
+  base64,
+  digestif,
+  jsont,
+  mirage-crypto-ec,
+  mirage-crypto-pk,
+  mirage-crypto-rng,
+  ounit2,
+  x509,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "jws";
+  version = "0.0.2";
+  src = fetchurl {
+    url = "https://github.com/robur-coop/jws/releases/download/v${finalAttrs.version}/jws-${finalAttrs.version}.tbz";
+    hash = "sha256-7qcxmuhMNkm0xyzVn2MI+mLyO7UbQe+4r0o6CX3XHD0=";
+  };
+
+  propagatedBuildInputs = [
+    base64
+    digestif
+    jsont
+    mirage-crypto-ec
+    mirage-crypto-pk
+  ];
+
+  doCheck = true;
+  checkInputs = [
+    mirage-crypto-rng
+    ounit2
+    x509
+  ];
+
+  meta = {
+    homepage = "https://git.robur.coop/robur/jws";
+    description = "Implementation of JSON Web Signature/Token (RFC 7515)";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.vbgl ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 110929adf504..f3ad8a983596 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1053,6 +1053,8 @@ let
         junit_alcotest = callPackage ../development/ocaml-modules/junit/alcotest.nix { };
         junit_ounit = callPackage ../development/ocaml-modules/junit/ounit.nix { };
 
+        jws = callPackage ../development/ocaml-modules/jws { };
+
         jwto = callPackage ../development/ocaml-modules/jwto { };
 
         ### K ###
