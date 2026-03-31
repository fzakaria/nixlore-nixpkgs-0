From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/18] gz-plugin: init at 4.0.0
Date: Tue, 31 Mar 2026 08:55:35 +0000
Message-ID: <505237.patch.647d3c96b270@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/647d3c96b270872550becb2c14bfac222b3ff006
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-plugin/package.nix | 78 +++++++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-plugin/package.nix

diff --git a/pkgs/by-name/gz/gz-plugin/package.nix b/pkgs/by-name/gz/gz-plugin/package.nix
new file mode 100644
index 000000000000..a60ae87ca70e
--- /dev/null
+++ b/pkgs/by-name/gz/gz-plugin/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  gz-utils,
+  ctestCheckHook,
+  python3,
+  gtest,
+  nix-update-script,
+  testers,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-plugin${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-plugin";
+    version = "4.0.0";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-plugin";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-cHpRXLKm3BHJJibL5VdLMHyRYAD3gLP7ageyFY13tZE=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildInputs = [
+      gz-cmake
+    ];
+
+    propagatedBuildInputs = [
+      gz-utils
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3
+    ];
+
+    checkInputs = [ gtest ];
+
+    postPatch = ''
+      # Fix shebang in testrunner.bash (uses #!/bin/bash which doesn't exist in sandbox)
+      patchShebangs test/static_assertions/testrunner.bash
+    '';
+
+    doCheck = true;
+
+    passthru = {
+      tests.pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+      updateScript = nix-update-script {
+        extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
+      };
+    };
+
+    meta = {
+      description = "Cross-platform C++ library for dynamically loading plugins";
+      homepage = "https://github.com/gazebosim/gz-plugin";
+      changelog = "https://github.com/gazebosim/gz-plugin/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "gz-plugin" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
