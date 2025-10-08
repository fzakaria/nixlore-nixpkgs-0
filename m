From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sfuzz: init at 0.7.1-unstable
Date: Wed, 08 Oct 2025 20:20:19 +0000
Message-ID: <450058.patch.28f3a1081b95@nixpkgs.nixlore.dev>
In-Reply-To: <450058@nixpkgs.nixlore.dev>
References: <450058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450058/commits/28f3a1081b959f7a8048639ad7463c993abd661c
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add updater and versionCheck
in contribution to #81418
---
 pkgs/by-name/sf/sfuzz/package.nix | 56 +++++++++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/sf/sfuzz/package.nix

diff --git a/pkgs/by-name/sf/sfuzz/package.nix b/pkgs/by-name/sf/sfuzz/package.nix
new file mode 100644
index 000000000000..55dc32e06026
--- /dev/null
+++ b/pkgs/by-name/sf/sfuzz/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  versionCheckHook,
+  gnugrep,
+  gnused,
+  gzip,
+  gnutar,
+  which,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sfuzz";
+  version = "0.7.1-unstable-2023-08-17";
+
+  src = fetchFromGitHub {
+    owner = "apconole";
+    repo = "Simple-Fuzzer";
+    rev = "e1b62bd8fe8950de81abb1c2606bdbe3ab037a95";
+    hash = "sha256-E5DuDWTRU8CsUfvqGIt0w+MKICdUuuMn8ho0JKX399w=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gnugrep
+    gnused
+    gzip
+    gnutar
+  ];
+
+  postPatch = ''
+    sed -i 's#\(WHICH=\).*#\1${lib.getExe which}#' configure
+  '';
+
+  makeFlags = [ "PREFIX=$(out)" ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
+  passthru.updateScript = unstableGitUpdater { };
+  preVersionCheck = ''
+    export version=$(echo '${finalAttrs.version}' | cut -d- -f1)
+  '';
+
+  meta = {
+    description = "A simple config-file driven block/mutation based fuzzing system";
+    mainProgram = "sfuzz";
+    homepage = "http://aconole.bytheb.org/projects/sfuzz";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ makefu ];
+    platforms = lib.platforms.linux;
+  };
+})
