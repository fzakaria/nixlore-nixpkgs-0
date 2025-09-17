From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_wizard-engine:_init_at_25=CE=B2.2881?=
Date: Wed, 17 Sep 2025 23:12:09 +0000
Message-ID: <443895.patch.e1b091919fe1@nixpkgs.nixlore.dev>
In-Reply-To: <443895@nixpkgs.nixlore.dev>
References: <443895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443895/commits/e1b091919fe1757364905bbf3ddcb556bf817561
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wizard-engine/package.nix | 78 +++++++++++++++++++++++
 pkgs/by-name/wi/wizard-engine/revs.patch  | 15 +++++
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/by-name/wi/wizard-engine/package.nix
 create mode 100644 pkgs/by-name/wi/wizard-engine/revs.patch

diff --git a/pkgs/by-name/wi/wizard-engine/package.nix b/pkgs/by-name/wi/wizard-engine/package.nix
new file mode 100644
index 000000000000..352909386e64
--- /dev/null
+++ b/pkgs/by-name/wi/wizard-engine/package.nix
@@ -0,0 +1,78 @@
+{
+  fetchFromGitHub,
+  jdk,
+  lib,
+  makeWrapper,
+  stdenv,
+  versionCheckHook,
+  virgil3,
+  which,
+}:
+
+stdenv.mkDerivation {
+  pname = "wizard-engine";
+  version = "25β.2881";
+
+  src = fetchFromGitHub {
+    owner = "titzer";
+    repo = "wizard-engine";
+    rev = "06338ec23bbcd877c3a3f6913389c9e7bf74645e";
+    # We need the full .git history here to mimic the behavior of the project's
+    # build.sh script which uses Git to compute the minor version number.
+    deepClone = true;
+    leaveDotGit = true;
+    postFetch = ''
+      cd $out
+      git rev-list --count HEAD > REVS
+      rm -rf .git
+    '';
+    hash = "sha256-N999o8iZ8ik4mceiXmGLBK7lJlWhidoP44+5iEx7OOg=";
+  };
+
+  patches = [ ./revs.patch ];
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  nativeBuildInputs = [
+    jdk
+    makeWrapper
+    virgil3
+    which
+  ];
+
+  installPhase =
+    if (stdenv.hostPlatform.system == "x86_64-linux") then
+      ''
+        runHook preInstall
+        mkdir -p $out/bin
+        mv bin/wizeng.x86-64-linux $out/bin/wizeng
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+        mkdir -p $out/bin
+        mv bin/wizeng.jvm.jar $out/bin/wizeng.jvm.jar
+        mv bin/wizeng.jvm $out/bin/wizeng
+        runHook postInstall
+      '';
+
+  # Allowing the default fixup phase to run causes the x86 binary to segfault.
+  fixupPhase = ''
+    runHook preFixup
+    runHook postFixup
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  meta = {
+    description = "Research WebAssembly Engine";
+    homepage = "https://github.com/titzer/wizard-engine";
+    license = lib.licenses.asl20;
+    mainProgram = "wizeng";
+    maintainers = with lib.maintainers; [ samestep ];
+  };
+}
diff --git a/pkgs/by-name/wi/wizard-engine/revs.patch b/pkgs/by-name/wi/wizard-engine/revs.patch
new file mode 100644
index 000000000000..0537a7eccfe0
--- /dev/null
+++ b/pkgs/by-name/wi/wizard-engine/revs.patch
@@ -0,0 +1,15 @@
+diff --git a/build.sh b/build.sh
+index f3a86446..eec9590c 100755
+--- a/build.sh
++++ b/build.sh
+@@ -102,9 +102,7 @@ function make_build_file() {
+ 		local build_data="$target $build_time by ${USER}@${HOST}"
+ 	fi
+ 
+-        # TODO: handle case where build is not in a git repo
+-	# TODO: use -redef-field instead of generating a build file
+-        REVS="$(git rev-list --count HEAD)"
++        REVS=$(< REVS)
+ 	echo "var unused__ = (Version.buildData = \"$build_data\", Version.minorVersion = $REVS);" > $build_file
+ 
+ 	echo $build_file
