From: "themadbit" <marktanui75@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reoxide: init at 0.6.1-unstable-2025-08-27
Date: Thu, 28 Aug 2025 10:56:30 +0000
Message-ID: <437882.patch.3b66e7e009e0@nixpkgs.nixlore.dev>
In-Reply-To: <437882@nixpkgs.nixlore.dev>
References: <437882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437882/commits/3b66e7e009e04268d998c7e51db0544aa5b9ff66
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: themadbit <marktanui75@gmail.com>
---
 pkgs/by-name/re/reoxide/package.nix | 89 +++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/re/reoxide/package.nix

diff --git a/pkgs/by-name/re/reoxide/package.nix b/pkgs/by-name/re/reoxide/package.nix
new file mode 100644
index 000000000000..08b634b57d44
--- /dev/null
+++ b/pkgs/by-name/re/reoxide/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  python3,
+  fetchFromGitea,
+  cacert,
+  clang,
+  meson,
+  pkg-config,
+  cppzmq,
+  libclang,
+  libllvm,
+}:
+python3.pkgs.buildPythonApplication rec {
+  pname = "reoxide";
+  version = "0.6.1-unstable-2025-08-27";
+  pyproject = true;
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "ReOxide";
+    repo = "reoxide";
+    rev = "0ba38caa8656aaf109f674c868bff708a7288bb0";
+    hash = "sha256-Pnqr4SuupGk0Fa9d5eJ/zWeJiE9gMxBeHvI2cZV60ew=";
+    nativeBuildInputs = [
+      meson
+      cacert
+    ];
+    postFetch = ''
+      pushd "$out"
+        for prj in subprojects/*.wrap; do
+          meson subprojects download "$(basename "$prj" .wrap)"
+          rm -rf subprojects/$(basename "$prj" .wrap)/.git
+        done
+      popd
+    '';
+  };
+
+  build-system = [
+    clang
+    pkg-config
+    python3.pkgs.meson
+    python3.pkgs.meson-python
+    python3.pkgs.ninja
+    python3.pkgs.setuptools
+  ];
+
+  dependencies = with python3.pkgs; [
+    cppzmq
+    libclang
+    libllvm
+    platformdirs
+    pyyaml
+    pyzmq
+  ];
+
+  mesonFlags = [
+    "-Db_ndebug=true"
+    "-Dextract-actions=enabled"
+  ];
+
+  postPatch = ''
+    # Replace version.py with a version that returns the package version
+    cat > scripts/version.py << 'EOF'
+    #! ${python3.interpreter}
+    import sys
+    if len(sys.argv) > 1 and sys.argv[1] == 'get-vcs':
+        print('${version}'.split('-')[0])
+    else:
+        exit(1)
+    EOF
+  '';
+
+  pythonImportsCheck = [
+    "reoxide"
+  ];
+
+  meta = {
+    description = "Plugin System for the Ghidra Decompiler";
+    homepage = "https://codeberg.org/ReOxide/reoxide";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      themadbit
+      eljamm
+    ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "reoxide";
+    platforms = lib.platforms.linux;
+  };
+}
