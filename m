From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ocamlPackages.kapla: init at 0.4.0
Date: Mon, 24 Aug 2026 13:35:52 +0000
Message-ID: <556069.patch.b3f5352c7c60@nixpkgs.nixlore.dev>
In-Reply-To: <556069@nixpkgs.nixlore.dev>
References: <556069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556069/commits/b3f5352c7c6035a41eeb055070f65cac9010cba9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kapla/add-rresult-dependency.patch        | 12 +++
 .../ocaml-modules/kapla/default.nix           | 83 +++++++++++++++++++
 pkgs/top-level/ocaml-packages.nix             |  2 +
 3 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/kapla/add-rresult-dependency.patch
 create mode 100644 pkgs/development/ocaml-modules/kapla/default.nix

diff --git a/pkgs/development/ocaml-modules/kapla/add-rresult-dependency.patch b/pkgs/development/ocaml-modules/kapla/add-rresult-dependency.patch
new file mode 100644
index 000000000000..ac6e250987b6
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kapla/add-rresult-dependency.patch
@@ -0,0 +1,12 @@
+diff --git a/bin/dune b/bin/dune
+index 1c1e128..c3b53f8 100644
+--- a/bin/dune
++++ b/bin/dune
+@@ -7,6 +7,7 @@
+   kapla_fs
+   kapla_sqlite
+   cmdliner
++  rresult
+   miou
+   logs
+   logs.fmt
diff --git a/pkgs/development/ocaml-modules/kapla/default.nix b/pkgs/development/ocaml-modules/kapla/default.nix
new file mode 100644
index 000000000000..a83155e1664b
--- /dev/null
+++ b/pkgs/development/ocaml-modules/kapla/default.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  buildDunePackage,
+  fetchFromCodeberg,
+  nix-update-script,
+  cmdliner,
+  bytesrw,
+  fmt,
+  eris,
+  base32,
+  psq,
+  lru,
+  miou,
+  sqlite3,
+  astring,
+  fpath,
+  rresult,
+  bos,
+  logs,
+  uuidm,
+  ptime,
+  htmlit,
+  zarith,
+  csexp,
+}:
+
+buildDunePackage (finalAttrs: {
+  pname = "kapla";
+  version = "0.4.0";
+
+  src = fetchFromCodeberg {
+    owner = "eris";
+    repo = "kapla";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xnPBv/20dH+fyNK6J/qJyyFTizhWfvbl6nUA8JzTRco=";
+  };
+
+  patches = [
+    # Replace with fetchpatch when https://codeberg.org/eris/kapla/pulls/2 is merged
+    ./add-rresult-dependency.patch
+  ];
+
+  postPatch = ''
+    rm -rf vendor
+  '';
+
+  nativeBuildInputs = [
+    cmdliner
+  ];
+
+  buildInputs = [
+    cmdliner
+    fmt
+    bytesrw
+    eris
+    base32
+    psq
+    lru
+    miou
+    sqlite3
+    astring
+    fpath
+    rresult
+    bos
+    logs
+    uuidm
+    ptime
+    htmlit
+    zarith
+    csexp
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "ERIS block storage and transport";
+    homepage = "https://codeberg.org/eris/kapla";
+    mainProgram = "kapla";
+    license = lib.licenses.agpl3Plus;
+    maintainers = [ lib.maintainers.sempiternal-aurora ];
+    teams = [ lib.teams.ngi ];
+  };
+})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 7b3bc38bd012..ee26c8e5b3f1 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1063,6 +1063,8 @@ let
           cmdliner = cmdliner_1;
         };
 
+        kapla = callPackage ../development/ocaml-modules/kapla { };
+
         kcas = callPackage ../development/ocaml-modules/kcas { };
 
         kdf = callPackage ../development/ocaml-modules/kdf { };
