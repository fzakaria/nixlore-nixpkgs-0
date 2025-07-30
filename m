From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ocamlPackages.sendmail: init at 0.12.0
Date: Wed, 30 Jul 2025 09:02:16 +0000
Message-ID: <429562.patch.4f0953e07f39@nixpkgs.nixlore.dev>
In-Reply-To: <429562@nixpkgs.nixlore.dev>
References: <429562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429562/commits/4f0953e07f393cbf0111af30416291b9d79d0f3d
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
index 293b6d6a16dc..5f7839023fe8 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1895,6 +1895,8 @@ let
 
         semver = callPackage ../development/ocaml-modules/semver { };
 
+        sendmail = callPackage ../development/ocaml-modules/colombe/sendmail.nix { };
+
         seq = callPackage ../development/ocaml-modules/seq { };
 
         seqes = callPackage ../development/ocaml-modules/seqes { };
