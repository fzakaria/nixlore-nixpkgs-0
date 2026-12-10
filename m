From: "Shun Ueda" <git@shunueda.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spork: init at 1.3.0
Date: Thu, 10 Dec 2026 17:29:29 +0000
Message-ID: <600433.patch.920bbad68b20@nixpkgs.nixlore.dev>
In-Reply-To: <600433@nixpkgs.nixlore.dev>
References: <600433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600433/commits/920bbad68b207bd99acd62bf96a56734576de76c
X-GitHub-Login: shunueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spork/package.nix | 74 +++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)
 create mode 100644 pkgs/by-name/sp/spork/package.nix

diff --git a/pkgs/by-name/sp/spork/package.nix b/pkgs/by-name/sp/spork/package.nix
new file mode 100644
index 000000000000..a299e9cbe793
--- /dev/null
+++ b/pkgs/by-name/sp/spork/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  janet,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "spork";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "janet-lang";
+    repo = "spork";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-H6QdzMXesedPmyGzq83H9rDxyw61Efv8BOPP+2rmulg=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ janet ];
+  buildInputs = [ janet ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    janet -l ./bundle -e '(build)'
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    export JANET_PATH=$out/lib/janet
+    mkdir -p $JANET_PATH $out/bin $out/share
+
+    janet --install .
+
+    for f in $JANET_PATH/bin/*; do
+      ln -s $f $out/bin/
+    done
+
+    if [[ -d $JANET_PATH/man ]]; then
+      ln -s $JANET_PATH/man $out/share/man
+    fi
+
+    runHook postInstall
+  '';
+
+  # The test suite imports spork as an installed module
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    janet -l ./bundle -e '(check)'
+
+    runHook postInstallCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Official contrib library of various Janet utility modules";
+    homepage = "https://github.com/janet-lang/spork";
+    changelog = "https://github.com/janet-lang/spork/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.shunueda ];
+    mainProgram = "janet-pm";
+    inherit (janet.meta) platforms;
+  };
+})
