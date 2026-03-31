From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/18] gz-fuel-tools: init at 11.0.0
Date: Tue, 31 Mar 2026 08:55:40 +0000
Message-ID: <505237.patch.6fb39d7d0bba@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/6fb39d7d0bba711f38c4a5c8d8576d26d9e94f92
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-fuel-tools/package.nix | 116 ++++++++++++++++++++++
 1 file changed, 116 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-fuel-tools/package.nix

diff --git a/pkgs/by-name/gz/gz-fuel-tools/package.nix b/pkgs/by-name/gz/gz-fuel-tools/package.nix
new file mode 100644
index 000000000000..9199045ad6c1
--- /dev/null
+++ b/pkgs/by-name/gz/gz-fuel-tools/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch2,
+  cmake,
+  ctestCheckHook,
+  pkg-config,
+  gz-cmake,
+  gz-common,
+  gz-msgs,
+  gz-tools,
+  curl,
+  jsoncpp,
+  libyaml,
+  libzip,
+  tinyxml-2,
+  python3,
+  gtest,
+  nix-update-script,
+  testers,
+  writableTmpDirAsHomeHook,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-fuel-tools${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-fuel-tools";
+    version = "11.0.0";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-fuel-tools";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-IFnaXBURpN5xTCxFjlcZk9n0sCsUnPBr3NUZrf7Xde0=";
+    };
+
+    patches = [
+      # The test YAML config points library_path at src/cmd/cmdfuel11 instead
+      # of the generated Ruby script in test/lib/ruby/gz/cmdfuel11. Merged
+      # upstream after 11.0.0: https://github.com/gazebosim/gz-fuel-tools/pull/501
+      (fetchpatch2 {
+        name = "fix-test-yaml-library-path.patch";
+        url = "https://github.com/gazebosim/gz-fuel-tools/commit/fa51b5d9ae12835192f11b8adb3ed0ddaff1d289.patch?full_index=1";
+        hash = "sha256-ntAznGPjfc0XBMMOsa61FjPI5wc50TxcuxwuAuhOJo4=";
+      })
+    ];
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      gz-cmake
+    ];
+
+    propagatedBuildInputs = [
+      libzip
+      curl
+      gz-common
+      gz-msgs
+      gz-tools
+      jsoncpp
+      libyaml
+      tinyxml-2
+    ];
+
+    nativeCheckInputs = [
+      ctestCheckHook
+      python3
+      writableTmpDirAsHomeHook
+    ];
+
+    checkInputs = [ gtest ];
+
+    disabledTests = [
+      # Requires network access (unavailable in Nix sandbox).
+      "UNIT_FuelClient_TEST"
+      "UNIT_Interface_TEST"
+      "UNIT_gz_TEST"
+      "UNIT_gz_src_TEST"
+    ];
+
+    preCheck = ''
+      # Point tests at the generated config files in the build tree.
+      export GZ_CONFIG_PATH=$PWD/test/conf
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
+      description = "Client library and command line tools for interacting with Gazebo Fuel servers";
+      homepage = "https://github.com/gazebosim/gz-fuel-tools";
+      changelog = "https://github.com/gazebosim/gz-fuel-tools/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      pkgConfigModules = [ "gz-fuel-tools" ];
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
