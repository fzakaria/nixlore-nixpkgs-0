From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: jdk-dashboard
Date: Wed, 16 Jul 2025 19:08:20 +0000
Message-ID: <425878.patch.22609961ff9c@nixpkgs.nixlore.dev>
In-Reply-To: <425878@nixpkgs.nixlore.dev>
References: <425878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425878/commits/22609961ff9c2beccf948f557f9ec63e1b1a161f
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is *very* early work.
---
 maintainers/scripts/jdk-dashboard.nix | 107 ++++++++++++++++++++++++++
 maintainers/scripts/jdk-dashboard.sh  |   3 +
 2 files changed, 110 insertions(+)
 create mode 100644 maintainers/scripts/jdk-dashboard.nix
 create mode 100755 maintainers/scripts/jdk-dashboard.sh

diff --git a/maintainers/scripts/jdk-dashboard.nix b/maintainers/scripts/jdk-dashboard.nix
new file mode 100644
index 000000000000..6ba63967e8a7
--- /dev/null
+++ b/maintainers/scripts/jdk-dashboard.nix
@@ -0,0 +1,107 @@
+let
+  pkgs = import <nixpkgs> { };
+  lib = pkgs.lib;
+
+  jdkPackages = {
+    corretto = {
+      hasDefault = false;
+      versions = [
+        "11"
+        "17"
+        "21"
+      ];
+    };
+    #     jetbrains.jdk = {
+    #       hasDefault = false;
+    #       versions = [ "11" "17" "21"];
+    #     };
+    # graalvmPackages.graalvm-ce
+    #     graalvm-ce = {
+    #       hasDefault = true;
+    #       versions = [];
+    #     };
+    # graalvmPackages.graalvm-oracle
+    #     graalvm-oracle = {
+    #       hasDefault = true;
+    #       versions = [ "_17"];
+    #     };
+    openjdk = {
+      hasDefault = true;
+      versions = [
+        "11"
+        "17"
+        "21"
+        "24"
+      ];
+    };
+    semeru-bin = {
+      hasDefault = true;
+      # -8 is unsupported on aarch64-darwin where I'm developing
+      versions = [
+        "-11"
+        "-17"
+        "-21"
+      ];
+    };
+    semeru-jre-bin = {
+      hasDefault = true;
+      # -8 is unsupported on aarch64-darwin where I'm developing
+      versions = [
+        "-11"
+        "-17"
+        "-21"
+      ];
+    };
+    temurin-bin = {
+      hasDefault = true;
+      versions = [
+        "-23"
+        "-24"
+      ];
+    };
+    temurin-jre-bin = {
+      hasDefault = true;
+      # -8 is unsupported on aarch64-darwin where I'm developing
+      versions = [
+        "-11"
+        "-17"
+        "-21"
+        "-23"
+        "-24"
+      ];
+    };
+    zulu = {
+      hasDefault = true;
+      versions = [
+        "11"
+        "17"
+        "21"
+        "24"
+      ];
+    };
+  };
+
+  getVersion =
+    name:
+    let
+      pkg = builtins.getAttr name pkgs;
+    in
+    pkg.version or (pkg.meta.version or "unknown");
+
+  flattenVersions =
+    attrset:
+    lib.flatten (
+      lib.mapAttrsToList (name: value: lib.map (version: "${name}${version}") value.versions) attrset
+    );
+
+  flatPackages = flattenVersions jdkPackages;
+
+  versionMap = builtins.listToAttrs (
+    builtins.map (name: {
+      inherit name;
+      value = getVersion name;
+    }) flatPackages
+  );
+
+in
+versionMap
diff --git a/maintainers/scripts/jdk-dashboard.sh b/maintainers/scripts/jdk-dashboard.sh
new file mode 100755
index 000000000000..89b4c3c6f172
--- /dev/null
+++ b/maintainers/scripts/jdk-dashboard.sh
@@ -0,0 +1,3 @@
+#!/bin/sh
+nix-instantiate --eval --strict --json "$(dirname "$0")"/jdk-dashboard.nix
+
