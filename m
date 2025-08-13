From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.sendmail: init at 0.12.0
Date: Wed, 13 Aug 2025 09:32:53 +0000
Message-ID: <433329.patch.013b209010d5@nixpkgs.nixlore.dev>
In-Reply-To: <433329@nixpkgs.nixlore.dev>
References: <433329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433329/commits/013b209010d568e91ca7025d4b0d019d1a1f8143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8c5b5260ecc17fdfd2c41e816b46ff43af91bf61)
---
 .../ocaml-modules/colombe/sendmail.nix        | 36 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/colombe/sendmail.nix

diff --git a/pkgs/development/ocaml-modules/colombe/sendmail.nix b/pkgs/development/ocaml-modules/colombe/sendmail.nix
new file mode 100644
index 000000000000..639102d95f96
--- /dev/null
+++ b/pkgs/development/ocaml-modules/colombe/sendmail.nix
@@ -0,0 +1,36 @@
+{
+  alcotest,
+  angstrom,
+  base64,
+  buildDunePackage,
+  colombe,
+  hxd,
+  ke,
+  lib,
+  logs,
+  mrmime,
+  rresult,
+  tls,
+}:
+
+buildDunePackage {
+  pname = "sendmail";
+  inherit (colombe) version src;
+  propagatedBuildInputs = [
+    base64
+    colombe
+    logs
+    rresult
+    hxd
+    ke
+    tls
+  ];
+  doCheck = true;
+  checkInputs = [
+    alcotest
+    mrmime
+  ];
+  meta = colombe.meta // {
+    description = "Library to be able to send an email";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 928a9f74b7c8..8574d7e5816b 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1953,6 +1953,8 @@ let
 
         semver = callPackage ../development/ocaml-modules/semver { };
 
+        sendmail = callPackage ../development/ocaml-modules/colombe/sendmail.nix { };
+
         seq = callPackage ../development/ocaml-modules/seq { };
 
         seqes = callPackage ../development/ocaml-modules/seqes { };
