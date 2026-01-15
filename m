From: "Romain Paquet" <rpqt@rpqt.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.happy-eyeballs-miou-unix: init at 2.0.1
Date: Thu, 15 Jan 2026 21:46:12 +0000
Message-ID: <480490.patch.07daef9f044e@nixpkgs.nixlore.dev>
In-Reply-To: <480490@nixpkgs.nixlore.dev>
References: <480490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480490/commits/07daef9f044e3b305e9822bc5ffcfad97568af64
X-GitHub-Login: rpqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../happy-eyeballs/miou-unix.nix              | 38 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix

diff --git a/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix b/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix
new file mode 100644
index 000000000000..de396a05174e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/happy-eyeballs/miou-unix.nix
@@ -0,0 +1,38 @@
+{
+  buildDunePackage,
+  happy-eyeballs,
+  cmdliner,
+  duration,
+  domain-name,
+  fmt,
+  ipaddr,
+  logs,
+  miou,
+  mtime,
+}:
+
+buildDunePackage {
+  pname = "happy-eyeballs-miou-unix";
+  inherit (happy-eyeballs) src version;
+
+  buildInputs = [
+    cmdliner
+    duration
+    domain-name
+    fmt
+    ipaddr
+    mtime
+  ];
+
+  propagatedBuildInputs = [
+    happy-eyeballs
+    logs
+    miou
+  ];
+
+  doCheck = true;
+
+  meta = happy-eyeballs.meta // {
+    description = "Connecting to a remote host via IP version 4 or 6 using Miou";
+  };
+}
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 51dfcd2c9b09..e454187653de 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -786,6 +786,10 @@ let
 
         happy-eyeballs-lwt = callPackage ../development/ocaml-modules/happy-eyeballs/lwt.nix { };
 
+        happy-eyeballs-miou-unix =
+          callPackage ../development/ocaml-modules/happy-eyeballs/miou-unix.nix
+            { };
+
         happy-eyeballs-mirage = callPackage ../development/ocaml-modules/happy-eyeballs/mirage.nix { };
 
         hashcons = callPackage ../development/ocaml-modules/hashcons { };
