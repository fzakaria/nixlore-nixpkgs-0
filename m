From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tink-tinkey: init at 1.14.1
Date: Sun, 22 Mar 2026 22:11:03 +0000
Message-ID: <502320.patch.09ed0ff73ac6@nixpkgs.nixlore.dev>
In-Reply-To: <502320@nixpkgs.nixlore.dev>
References: <502320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502320/commits/09ed0ff73ac68a8bc7269cc26b65e412c1bd0ccd
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tink-tinkey/bazel-deps.nix |   9 ++
 pkgs/by-name/ti/tink-tinkey/package.nix    | 126 +++++++++++++++++++++
 2 files changed, 135 insertions(+)
 create mode 100644 pkgs/by-name/ti/tink-tinkey/bazel-deps.nix
 create mode 100644 pkgs/by-name/ti/tink-tinkey/package.nix

diff --git a/pkgs/by-name/ti/tink-tinkey/bazel-deps.nix b/pkgs/by-name/ti/tink-tinkey/bazel-deps.nix
new file mode 100644
index 000000000000..5b4ead5cfa6f
--- /dev/null
+++ b/pkgs/by-name/ti/tink-tinkey/bazel-deps.nix
@@ -0,0 +1,9 @@
+{
+  fetchurl,
+}:
+{
+  rules_cc = fetchurl {
+    url = "https://github.com/bazelbuild/rules_cc/releases/download/0.0.9/rules_cc-0.0.9.tar.gz";
+    hash = "sha256-IDeHW5pEVtzkp50RKorohbvEqtlo5lh9ym5k86CQDN8=";
+  };
+}
diff --git a/pkgs/by-name/ti/tink-tinkey/package.nix b/pkgs/by-name/ti/tink-tinkey/package.nix
new file mode 100644
index 000000000000..22504a44ddc6
--- /dev/null
+++ b/pkgs/by-name/ti/tink-tinkey/package.nix
@@ -0,0 +1,126 @@
+{
+  bazel_7,
+  buildBazelPackage,
+  fetchFromGitHub,
+  fetchurl,
+  gitMinimal,
+  jdk,
+  lib,
+  makeBinaryWrapper,
+  stdenvNoCC,
+}:
+let
+  registry = fetchFromGitHub {
+    owner = "bazelbuild";
+    repo = "bazel-central-registry";
+    rev = "92bea04650495d702fdc319d3db4fe7f79a72725";
+    hash = "sha256-DMHG/SflKJ+o5PqQTyyeXjaDnuUyKIQhHOzK6C1NG18=";
+  };
+  bazelDeps = import ./bazel-deps.nix {
+    fetchurl =
+      args:
+      stdenvNoCC.mkDerivation {
+        name = "bazel-dep-unpacked";
+        src = fetchurl args;
+        dontUnpack = true;
+        dontConfigure = true;
+        dontBuild = true;
+        installPhase = ''
+          mkdir $out
+          tar -C $out -xf $src
+          chmod -R u+w $out
+          shopt -s dotglob nullglob
+          files=($out/*)
+          if [ ''${#files[@]} -eq 1 ] && [ -d "''${files[0]}" ]; then
+            tmp="''${files[0]}.tmp"
+            mv "''${files[0]}" "$tmp"
+            mv "$tmp"/* $out/
+            rmdir "$tmp"
+          fi
+        '';
+      };
+  };
+in
+buildBazelPackage rec {
+  pname = "tink-tinkey";
+  version = "1.14.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  env = {
+    JAVA_HOME = jdk.home;
+    USE_BAZEL_VERSION = bazel_7.version;
+  };
+
+  src = fetchFromGitHub {
+    owner = "tink-crypto";
+    repo = "tink-tinkey";
+    tag = "v${version}";
+    hash = "sha256-NZaRggTJD4JBRxrtknYcNKlet6ubXSPEO1zjbVQeGGo=";
+  };
+
+  nativeBuildInputs = [
+    gitMinimal
+    jdk
+    makeBinaryWrapper
+  ];
+
+  bazel = bazel_7;
+
+  bazelTargets = [ "//:tinkey_deploy.jar" ];
+
+  fetchConfigured = true;
+
+  bazelFlags = [
+    "--registry"
+    "file://${registry}"
+    "--tool_java_runtime_version=local_jdk"
+    "--java_runtime_version=local_jdk"
+    "--extra_toolchains=@@rules_python~//python/runtime_env_toolchains:all"
+    "--cxxopt=-std=c++17"
+    "--host_cxxopt=-std=c++17"
+  ]
+  ++ (lib.sort (a: b: a < b) (
+    lib.mapAttrsToList (name: dep: "--override_repository=${name}=${dep}") bazelDeps
+  ));
+
+  fetchAttrs = {
+    /*
+      Remove all auto-generated local toolchains and their marker
+      files to fix fetch phase non-determinism (e.g. from different
+      CPU counts in CI)
+    */
+    preInstall = ''
+      chmod -R +w "$bazelOut"/external
+      rm -rf \
+        "$bazelOut"/external/{*local_config_*,*local_jdk*,*remotejdk*,*remote_jdk*,*bazel_tools*,*sh_posix_config*,*host_platform*,*go_toolchains*,*.marker,rules_jvm_external~~maven~maven/*_argsfile}
+    '';
+
+    hash = "sha256-Iwwknnl4r4nWC4fZiLJ015PSJsnSuMOre3+reViGa20=";
+  };
+
+  postPatch = ''
+    rm .bazelversion
+  '';
+
+  buildAttrs.installPhase = ''
+    runHook preInstall
+
+    install -Dm644 bazel-bin/tinkey_deploy.jar \
+      --target-directory="$out"/share/java
+    makeWrapper ${lib.getExe' jdk "java"} $out/bin/tinkey \
+      --add-flags "-cp $out/share/java/tinkey_deploy.jar com.google.crypto.tink.tinkey.Tinkey"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Command line tool for Tink";
+    homepage = "https://github.com/tink-crypto/tink-tinkey";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+    mainProgram = "tinkey";
+    maintainers = with lib.maintainers; [ tbutter ];
+  };
+}
