From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jerryscript: init at 3.0.0
Date: Fri, 25 Jul 2025 21:51:36 +0000
Message-ID: <428456.patch.e2ce8a39872e@nixpkgs.nixlore.dev>
In-Reply-To: <428456@nixpkgs.nixlore.dev>
References: <428456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428456/commits/e2ce8a39872ec028fb4e67c8866cd6bf5e77e863
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jerryscript/package.nix | 97 +++++++++++++++++++++++++
 1 file changed, 97 insertions(+)
 create mode 100644 pkgs/by-name/je/jerryscript/package.nix

diff --git a/pkgs/by-name/je/jerryscript/package.nix b/pkgs/by-name/je/jerryscript/package.nix
new file mode 100644
index 000000000000..300a6618fcd4
--- /dev/null
+++ b/pkgs/by-name/je/jerryscript/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  python3,
+  validatePkgConfig,
+  versionCheckHook,
+  testers,
+  nix-update-script,
+
+  enableCmdline ? !stdenv.hostPlatform.isNone,
+  enableMath ? false,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jerryscript";
+  version = "3.0.0";
+
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "jerryscript-project";
+    repo = "jerryscript";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Evu4qLlwg3Sf9w/ojtZMNxGJEtopHgKnwqlpf115zD4=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "JERRY_CMDLINE" enableCmdline)
+    (lib.cmakeBool "JERRY_MATH" enableMath)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+  ];
+
+  nativeCheckInputs = [
+    python3
+  ];
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+
+    pushd ../
+    python3 tools/run-tests.py --unittests
+    popd
+
+    runHook postCheck
+  '';
+
+  # Uses a custom lib variable that ignores what nixpkgs's cmake setupHook specifies.
+  postInstall = ''
+    mkdir -p "$lib/lib"
+    mv "$out/lib/"*.so "$lib/lib"
+  '';
+
+  nativeInstallCheckInputs = [
+    validatePkgConfig
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+  postInstallCheck = ''
+    echo 'print("Hello" + " " + "World!")' | \
+    "$out/bin/jerry" - | \
+    cmp - <(echo "Hello World!")
+  '';
+
+  passthru = {
+    tests.pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Lightweight JavaScript engine for resource-constrained devices";
+    homepage = "https://jerryscript.net/";
+    downloadPage = "https://github.com/jerryscript-project/jerryscript/";
+    changelog = "https://github.com/jerryscript-project/jerryscript/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    mainProgram = "jerry";
+    pkgConfigModules = [
+      "libjerry-core"
+      "libjerry-ext"
+      "libjerry-port"
+    ];
+    maintainers = with lib.maintainers; [ RossSmyth ];
+  };
+})
