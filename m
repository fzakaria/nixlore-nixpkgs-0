From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests.splicing: Add
Date: Sun, 20 Jul 2025 18:21:55 +0000
Message-ID: <426984.patch.249817807ff7@nixpkgs.nixlore.dev>
In-Reply-To: <426984@nixpkgs.nixlore.dev>
References: <426984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426984/commits/249817807ff798da7bffd4936f1ef245c17302b8
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix          |  2 ++
 pkgs/test/splicing/default.nix | 43 ++++++++++++++++++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/test/splicing/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index fe6f9eb43852..52e419919ef5 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -146,6 +146,8 @@ with pkgs;
 
   cross = recurseIntoAttrs (callPackage ./cross { });
 
+  splicing = callPackage ./splicing { };
+
   php = recurseIntoAttrs (callPackages ./php { });
 
   pkg-config = recurseIntoAttrs (callPackage ../top-level/pkg-config/tests.nix { }) // {
diff --git a/pkgs/test/splicing/default.nix b/pkgs/test/splicing/default.nix
new file mode 100644
index 000000000000..cb72e7e38d77
--- /dev/null
+++ b/pkgs/test/splicing/default.nix
@@ -0,0 +1,43 @@
+{
+  pkgs,
+  stdenvNoCC,
+  lib,
+}:
+let
+  zshPath = ../../by-name/zs/zsh/package.nix;
+  pkgsCross =
+    pkgs.pkgsCross.${
+      if stdenvNoCC.buildPlatform.isAarch64 then "gnu64" else "aarch64-multiplatform"
+    }.__splicedPackages;
+  tests = [
+    ({
+      name = "spliceSingle";
+      expr = (pkgsCross.callPackageSplice zshPath { }).__spliced == pkgsCross.zsh.__spliced;
+      expected = true;
+    })
+    ({
+      name = "spliceSingleOverride";
+      expr =
+        (pkgsCross.callPackageSplice zshPath {
+          pcre2 = pkgsCross.pcre-cpp;
+        }) == (pkgsCross.zsh.override { pcre2 = pkgsCross.pcre-cpp; });
+      expected = true;
+    })
+  ];
+in
+{
+  test-splicing = stdenvNoCC.mkDerivation {
+    name = "test-splicing";
+    passthru = {
+      inherit tests;
+    };
+    buildCommand =
+      ''
+        touch $out
+      ''
+      + lib.concatMapStringsSep "\n" (
+        t:
+        "([[ ${lib.boolToString t.expr} == ${lib.boolToString t.expected} ]] && echo '${t.name} success') || (echo '${t.name} fail' && exit 1)"
+      ) tests;
+  };
+}
