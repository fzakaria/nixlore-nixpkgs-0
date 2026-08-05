From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tests.nukeReferences: init
Date: Wed, 05 Aug 2026 10:33:47 +0000
Message-ID: <549486.patch.3f542756fa46@nixpkgs.nixlore.dev>
In-Reply-To: <549486@nixpkgs.nixlore.dev>
References: <549486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549486/commits/3f542756fa46ce323a488ed1b8391227581e6dc1
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/default.nix                 |  2 +
 pkgs/test/nuke-references/default.nix | 96 +++++++++++++++++++++++++++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/test/nuke-references/default.nix

diff --git a/pkgs/test/default.nix b/pkgs/test/default.nix
index d872ec067a7c..fb07583d68bf 100644
--- a/pkgs/test/default.nix
+++ b/pkgs/test/default.nix
@@ -277,6 +277,8 @@ in
 
   substitute = recurseIntoAttrs (callPackage ./substitute { });
 
+  nukeReferences = recurseIntoAttrs (callPackage ./nuke-references { });
+
   build-environment-info = callPackage ./build-environment-info { };
 
   rust-hooks = recurseIntoAttrs (callPackages ../build-support/rust/hooks/test { });
diff --git a/pkgs/test/nuke-references/default.nix b/pkgs/test/nuke-references/default.nix
new file mode 100644
index 000000000000..255007128a65
--- /dev/null
+++ b/pkgs/test/nuke-references/default.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  nukeReferences,
+  runCommand,
+}:
+
+let
+  hash1 = lib.strings.replicate 32 "a";
+  hash2 = lib.strings.replicate 32 "b";
+  hash3 = lib.strings.replicate 32 "c";
+  fakeHash = lib.strings.replicate 32 "e";
+
+  mkTest =
+    {
+      name,
+      input,
+      expected,
+      extraNukeRefsArgs ? [ ],
+    }:
+    runCommand "nuke-refs-test-${name}" { } ''
+      printf -- ${lib.escapeShellArg input} > input
+      printf -- ${lib.escapeShellArg expected} > expected
+
+      cp input actual
+      ${lib.getExe nukeReferences} ${lib.escapeShellArgs extraNukeRefsArgs} actual
+
+      if ! cmp -s actual expected; then
+        echo "nuke-refs test '${name}' failed: output did not match expectation"
+        echo "--- input ---"; od -c input
+        echo "--- expected ---"; od -c expected
+        echo "--- actual ---"; od -c actual
+        exit 1
+      fi
+
+      touch $out
+    '';
+in
+{
+  storeDirPrefixWithoutValidHash =
+    let
+      content = ''
+        ${builtins.storeDir}/short-name
+        ${builtins.storeDir}/ABCDEFGHIJKLMNOPQRSTUVWXYZ012345-name
+        ${builtins.storeDir}/${hash1}NODASH
+        ${builtins.storeDir}/
+      '';
+    in
+    mkTest {
+      name = "storedir-prefix-without-valid-hash";
+      input = content;
+      expected = content;
+    };
+
+  hashWithoutStoreDirPrefix =
+    let
+      content = ''
+        ${hash1}-name.so
+        /some/other/dir/${hash1}-name.so
+      '';
+    in
+    mkTest {
+      name = "hash-without-storedir-prefix";
+      input = content;
+      expected = content;
+    };
+
+  bytes = mkTest {
+    name = "bytes";
+    # `\x..` will be interpreted by `printf`
+    input = "\\x7fELF\\x00\\x00\\x00\\x00${builtins.storeDir}/${hash1}-foo.so\\x00\\x00\\x00some\\x00embedded\\x00nulls\\x00here${builtins.storeDir}/${hash2}-bar.so\\x00";
+    expected = "\\x7fELF\\x00\\x00\\x00\\x00${builtins.storeDir}/${fakeHash}-foo.so\\x00\\x00\\x00some\\x00embedded\\x00nulls\\x00here${builtins.storeDir}/${fakeHash}-bar.so\\x00";
+  };
+
+  excludeOnBytes = mkTest {
+    name = "exclude-on-bytes";
+    input = "\\x7fELF\\x00\\x00\\x00\\x00${builtins.storeDir}/${hash1}-foo.so\\x00\\x00\\x00some\\x00embedded\\x00nulls\\x00here${builtins.storeDir}/${hash2}-bar.so\\x00";
+    expected = "\\x7fELF\\x00\\x00\\x00\\x00${builtins.storeDir}/${hash1}-foo.so\\x00\\x00\\x00some\\x00embedded\\x00nulls\\x00here${builtins.storeDir}/${fakeHash}-bar.so\\x00";
+    extraNukeRefsArgs = [
+      "-e"
+      "${builtins.storeDir}/${hash1}-foo.so"
+    ];
+  };
+
+  # This verifies that the regex built by multiple `-e` arguments works correctly
+  excludeTwoOnBytes = mkTest {
+    name = "exclude-two-on-bytes";
+    input = "\\x7fELF\\x00\\x00\\x00\\x00${builtins.storeDir}/${hash1}-a.so\\x00${builtins.storeDir}/${hash2}-b.so\\x00${builtins.storeDir}/${hash3}-c.so\\x00";
+    expected = "\\x7fELF\\x00\\x00\\x00\\x00${builtins.storeDir}/${hash1}-a.so\\x00${builtins.storeDir}/${fakeHash}-b.so\\x00${builtins.storeDir}/${hash3}-c.so\\x00";
+    extraNukeRefsArgs = [
+      "-e"
+      "${builtins.storeDir}/${hash1}-a.so"
+      "-e"
+      "${builtins.storeDir}/${hash3}-c.so"
+    ];
+  };
+}
