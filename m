From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgConfigCheckHook.tests.check-propagated-requires: init
Date: Mon, 09 Nov 2026 03:52:13 +0000
Message-ID: <585253.patch.052fb8191119@nixpkgs.nixlore.dev>
In-Reply-To: <585253@nixpkgs.nixlore.dev>
References: <585253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585253/commits/052fb81911191e79ccf93c46d0ec3bc5e7a43374
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../tests/check-propagated-requires.nix       | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/pk/pkgConfigCheckHook/tests/check-propagated-requires.nix

diff --git a/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-propagated-requires.nix b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-propagated-requires.nix
new file mode 100644
index 000000000000..f6ae6f6df481
--- /dev/null
+++ b/pkgs/by-name/pk/pkgConfigCheckHook/tests/check-propagated-requires.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenvNoCC,
+  pkgConfigCheckHook,
+}:
+
+let
+  dep = stdenvNoCC.mkDerivation {
+    pname = "dep";
+    version = "1.0.0";
+    name = "pkg-config-check-hook--check-propagated-requires-dep";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = null;
+    dontUnpack = true;
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/lib/pkgconfig
+      cat > $out/lib/pkgconfig/dep.pc <<EOF
+      Name: dep
+      Description: propagated dependency
+      Version: $version
+      EOF
+
+      runHook postInstall
+    '';
+
+    nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+    pkgConfigModules = [ "dep" ];
+    doInstallCheck = true;
+
+    meta.platforms = lib.platforms.all;
+  };
+in
+stdenvNoCC.mkDerivation {
+  # explicit pname and version are required for the hook to work but
+  # name is manually set to keep drvPath consistent across
+  # tests for pkgConfigCheckHook
+  pname = "test";
+  version = "1.0.0";
+  name = "pkg-config-check-hook--check-propagated-requires";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # src is required to be passed to mkDerivation
+  src = null;
+  dontUnpack = true;
+
+  # the module's Requires is only resolvable through pkg-config's setup
+  # hook, which the check hook must propagate
+  propagatedBuildInputs = [ dep ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/pkgconfig
+    cat > $out/lib/pkgconfig/test.pc <<EOF
+    Name: test
+    Description: test module
+    Version: $version
+    Requires: dep
+    EOF
+
+    runHook postInstall
+  '';
+
+  nativeInstallCheckInputs = [ pkgConfigCheckHook ];
+  pkgConfigModules = [ "test" ];
+  doInstallCheck = true;
+
+  meta.platforms = lib.platforms.all;
+}
