From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tk-9_1: init at 9.1.0
Date: Wed, 30 Sep 2026 10:17:25 +0000
Message-ID: <568567.patch.a76b31775637@nixpkgs.nixlore.dev>
In-Reply-To: <568567@nixpkgs.nixlore.dev>
References: <568567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568567/commits/a76b31775637069502687bec4a9161c36de83122
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/tk/9.1.nix     | 23 +++++++++++++++++++++++
 pkgs/development/libraries/tk/generic.nix | 12 +++++++++---
 pkgs/top-level/all-packages.nix           |  1 +
 3 files changed, 33 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/libraries/tk/9.1.nix

diff --git a/pkgs/development/libraries/tk/9.1.nix b/pkgs/development/libraries/tk/9.1.nix
new file mode 100644
index 000000000000..b83892a849e0
--- /dev/null
+++ b/pkgs/development/libraries/tk/9.1.nix
@@ -0,0 +1,23 @@
+{
+  callPackage,
+  fetchzip,
+  tcl,
+  ...
+}@args:
+
+callPackage ./generic.nix (
+  args
+  // {
+
+    src = fetchzip {
+      url = "mirror://sourceforge/tcl/tk${tcl.version}-src.tar.gz";
+      hash = "sha256-GhCJF3hF3izK6oYEJIaxoGRn3PHPigJv2ThWBTS6bTE=";
+    };
+
+    patches = [
+      # https://core.tcl-lang.org/tk/tktview/765642ffffffffffffff
+      ./tk-8_6_13-find-library.patch
+    ];
+
+  }
+)
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index dae3651d64be..b8d235497ea4 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -4,6 +4,7 @@
   src,
   pkg-config,
   tcl,
+  harfbuzz,
   libxft,
   zip,
   zlib,
@@ -75,9 +76,14 @@ tcl.mkTclDerivation {
     # Only used to detect the presence of zlib. Could be replaced with a stub.
     zip
   ];
-  buildInputs = lib.optionals (lib.versionAtLeast tcl.version "9.0") [
-    zlib
-  ];
+  buildInputs =
+    lib.optionals (lib.versionAtLeast tcl.version "9.0") [
+      zlib
+    ]
+    ++ lib.optionals (lib.versionAtLeast tcl.version "9.1") [
+      # For --enable-bidi
+      harfbuzz
+    ];
 
   propagatedBuildInputs = [
     libxft
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 56d81bc4900a..68f87938cad8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6632,6 +6632,7 @@ with pkgs;
 
   tk = tk-8_6;
 
+  tk-9_1 = callPackage ../development/libraries/tk/9.1.nix { tcl = tcl-9_1; };
   tk-9_0 = callPackage ../development/libraries/tk/9.0.nix { tcl = tcl-9_0; };
   tk-8_6 = callPackage ../development/libraries/tk/8.6.nix { };
 
