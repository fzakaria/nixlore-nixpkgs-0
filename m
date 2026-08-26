From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libxml2Python: move to pkgs/by-name
Date: Wed, 26 Aug 2026 23:52:53 +0000
Message-ID: <556860.patch.4207733405a8@nixpkgs.nixlore.dev>
In-Reply-To: <556860@nixpkgs.nixlore.dev>
References: <556860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556860/commits/4207733405a80f4d94a7b0cbc658336b033d7566
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 pkgs/by-name/li/libxml2Python/package.nix | 27 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           | 24 --------------------
 2 files changed, 27 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/by-name/li/libxml2Python/package.nix

diff --git a/pkgs/by-name/li/libxml2Python/package.nix b/pkgs/by-name/li/libxml2Python/package.nix
new file mode 100644
index 000000000000..9938a0376707
--- /dev/null
+++ b/pkgs/by-name/li/libxml2Python/package.nix
@@ -0,0 +1,27 @@
+{
+  buildEnv,
+  libxml2,
+  python3,
+}:
+let
+  pythonLibxml2 = python3.pkgs.libxml2;
+in
+buildEnv {
+  # slightly hacky
+  name = "libxml2+py-${libxml2.version}";
+  paths = with pythonLibxml2; [
+    dev
+    bin
+    py
+  ];
+  # Avoid update.nix/tests conflicts with libxml2.
+  passthru = removeAttrs pythonLibxml2.passthru [
+    "updateScript"
+    "tests"
+  ];
+  # the hook to find catalogs is hidden by buildEnv
+  postBuild = ''
+    mkdir "$out/nix-support"
+    cp '${pythonLibxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 265e27ec5f48..552a9890a6f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6111,30 +6111,6 @@ with pkgs;
     libxml2
     ;
 
-  libxml2Python =
-    let
-      inherit (python3.pkgs) libxml2;
-    in
-    pkgs.buildEnv {
-      # slightly hacky
-      name = "libxml2+py-${res.libxml2.version}";
-      paths = with libxml2; [
-        dev
-        bin
-        py
-      ];
-      # Avoid update.nix/tests conflicts with libxml2.
-      passthru = removeAttrs libxml2.passthru [
-        "updateScript"
-        "tests"
-      ];
-      # the hook to find catalogs is hidden by buildEnv
-      postBuild = ''
-        mkdir "$out/nix-support"
-        cp '${libxml2.dev}/nix-support/propagated-build-inputs' "$out/nix-support/"
-      '';
-    };
-
   libxmlxx = callPackage ../development/libraries/libxmlxx { };
   libxmlxx3 = callPackage ../development/libraries/libxmlxx/v3.nix { };
 
