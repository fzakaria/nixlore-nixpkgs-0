From: "Taylor Howard" <taylorhoward@me.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] gz-tools: init at 2.0.4
Date: Tue, 31 Mar 2026 08:55:36 +0000
Message-ID: <505237.patch.cedf3f5f8256@nixpkgs.nixlore.dev>
In-Reply-To: <505237@nixpkgs.nixlore.dev>
References: <505237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505237/commits/cedf3f5f8256569b885812297329370c40fbe2b6
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gz/gz-tools/package.nix | 64 ++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/gz/gz-tools/package.nix

diff --git a/pkgs/by-name/gz/gz-tools/package.nix b/pkgs/by-name/gz/gz-tools/package.nix
new file mode 100644
index 000000000000..f44f4eb32465
--- /dev/null
+++ b/pkgs/by-name/gz/gz-tools/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gz-cmake,
+  ruby,
+  testers,
+  nix-update-script,
+}:
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    versionPrefix = "gz-tools${lib.versions.major finalAttrs.version}";
+  in
+  {
+    pname = "gz-tools";
+    version = "2.0.4";
+
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    src = fetchFromGitHub {
+      owner = "gazebosim";
+      repo = "gz-tools";
+      tag = "${versionPrefix}_${finalAttrs.version}";
+      hash = "sha256-WVeZg7Wreqz0eScbrgELEAsmpfr1Dy7HogZFjGEht/I=";
+    };
+
+    nativeBuildInputs = [
+      cmake
+    ];
+
+    buildInputs = [
+      gz-cmake
+      ruby
+    ];
+
+    doCheck = true;
+
+    nativeCheckInputs = [ ruby ];
+
+    passthru = {
+      tests.version = testers.testVersion {
+        package = finalAttrs.finalPackage;
+        command = "gz --help";
+        version = finalAttrs.version;
+      };
+      updateScript = nix-update-script {
+        extraArgs = [ "--version-regex=${versionPrefix}_([\\d\\.]+)" ];
+      };
+    };
+
+    meta = {
+      description = "Command line tools for the Gazebo libraries";
+      homepage = "https://github.com/gazebosim/gz-tools";
+      changelog = "https://github.com/gazebosim/gz-tools/blob/${finalAttrs.src.tag}/Changelog.md";
+      license = lib.licenses.asl20;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
+      mainProgram = "gz";
+      maintainers = with lib.maintainers; [ taylorhoward92 ];
+    };
+  }
+)
