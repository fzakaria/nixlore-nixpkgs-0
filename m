From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksh93: init at 1.0.10
Date: Mon, 20 Oct 2025 15:02:07 +0000
Message-ID: <453889.patch.dc9b67d5c058@nixpkgs.nixlore.dev>
In-Reply-To: <453889@nixpkgs.nixlore.dev>
References: <453889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453889/commits/dc9b67d5c058fba4a8360d3f8b03a49c640106cd
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ks/ksh93/darwin-install-names.patch       | 10 ++++
 pkgs/by-name/ks/ksh93/package.nix             | 60 +++++++++++++++++++
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ks/ksh93/darwin-install-names.patch
 create mode 100644 pkgs/by-name/ks/ksh93/package.nix

diff --git a/pkgs/by-name/ks/ksh93/darwin-install-names.patch b/pkgs/by-name/ks/ksh93/darwin-install-names.patch
new file mode 100644
index 000000000000..c08f1ea85ac9
--- /dev/null
+++ b/pkgs/by-name/ks/ksh93/darwin-install-names.patch
@@ -0,0 +1,10 @@
+--- a/src/cmd/INIT/dylink.sh
++++ b/src/cmd/INIT/dylink.sh
+@@ -126,6 +126,6 @@
+ 	case $HOSTTYPE in
+ 	darwin.*)
+ 		do_link "lib/$lib_file" -dynamiclib \
+-			-Wl,-dylib_install_name -Wl,"$lib_linkname" \
++			-Wl,-dylib_install_name -Wl,"$out/$lib_linkname" \
+ 			"$@" -L"$dest_dir/lib" $l_flags
+ 		;;
diff --git a/pkgs/by-name/ks/ksh93/package.nix b/pkgs/by-name/ks/ksh93/package.nix
new file mode 100644
index 000000000000..586175b98702
--- /dev/null
+++ b/pkgs/by-name/ks/ksh93/package.nix
@@ -0,0 +1,60 @@
+{
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+  lib,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ksh93";
+  version = "1.0.10";
+
+  src = fetchFromGitHub {
+    owner = "ksh93";
+    repo = "ksh";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-hrXW+PKQ6v0CCKiZ8E3HAEcrt9m4ZO5QfwFT9rCgbxc=";
+  };
+
+  patches = [
+    ./darwin-install-names.patch
+  ];
+
+  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    fixDarwinDylibNames
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    ./bin/package make
+    runHook postBuild
+  '';
+
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    ./bin/package test
+    runHook postCheck
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    ./bin/package install $out
+    runHook postInstall
+  '';
+
+  passthru = {
+    shellPath = "/bin/ksh";
+  };
+
+  meta = {
+    description = "KornShell 93u+m";
+    branch = "1.0";
+    homepage = "https://github.com/ksh93/ksh";
+    downloadPage = "https://github.com/ksh93/ksh";
+    changelog = "https://github.com/ksh93/ksh/blob/${finalAttrs.src.tag}/NEWS";
+    license = lib.licenses.epl20;
+    maintainers = with lib.maintainers; [ prince213 ];
+    mainProgram = "ksh";
+    platforms = lib.platforms.unix;
+  };
+})
