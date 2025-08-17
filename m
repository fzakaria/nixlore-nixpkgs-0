From: "kpbaks" <kristoffer.pbs@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qman: init at 0.15.0
Date: Sun, 17 Aug 2025 18:55:01 +0000
Message-ID: <434528.patch.e31516e121aa@nixpkgs.nixlore.dev>
In-Reply-To: <434528@nixpkgs.nixlore.dev>
References: <434528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434528/commits/e31516e121aa2c7dbde7eba668f3d1806d766b49
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qm/qman/package.nix | 94 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix  |  4 ++
 2 files changed, 98 insertions(+)
 create mode 100644 pkgs/by-name/qm/qman/package.nix

diff --git a/pkgs/by-name/qm/qman/package.nix b/pkgs/by-name/qm/qman/package.nix
new file mode 100644
index 000000000000..083e0d8e1a57
--- /dev/null
+++ b/pkgs/by-name/qm/qman/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  meson,
+  ninja,
+  pkg-config,
+  cmake,
+  man,
+  groff,
+  xdg-utils,
+  fetchFromGitHub,
+  cogapp,
+  ncurses,
+  zlib,
+  bzip2,
+  xz,
+  cunit,
+  nix-update-script,
+  versionCheckHook,
+  testers,
+  qman,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "qman";
+  version = "1.5.0";
+
+  src = fetchFromGitHub {
+    owner = "plp13";
+    repo = "qman";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pgxRk3XSR+pqPlfL65BTLI3vvGTP0GooT5ovompbx7E=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    cmake
+    cogapp
+  ];
+
+  buildInputs = [
+    ncurses
+    zlib
+    bzip2
+    xz
+    cunit
+  ];
+
+  # https://github.com/plp13/qman/blob/main/doc/BUILDING.md#meson-options
+  mesonFlags = [
+    (lib.mesonEnable "man-pages" true)
+    (lib.mesonEnable "gzip" true)
+    (lib.mesonEnable "bzip2" true)
+    (lib.mesonEnable "lzma" true)
+    (lib.mesonEnable "tests" true)
+    (lib.mesonEnable "docs" false)
+    (lib.mesonEnable "config" false)
+  ];
+
+  postPatch = ''
+    # qman uses absolute path lookups to find external programs such as `man`
+    # instead of traversing $PATH.
+    # https://github.com/plp13/qman/blob/v1.5.0/src/config_def.py#L180-L186
+    substituteInPlace ./src/config_def.py \
+      --replace-fail /usr/bin/man ${man}/bin/man \
+      --replace-fail /usr/bin/whatis ${man}/bin/whatis \
+      --replace-fail /usr/bin/apropos ${man}/bin/apropos \
+      --replace-fail /usr/bin/groff ${groff}/bin/groff \
+      --replace-fail /usr/bin/xdg-open ${xdg-utils}/bin/xdg-open \
+      --replace-fail /usr/bin/xdg-email ${xdg-utils}/bin/xdg-email
+
+    patchShebangs ./src/qman_tests_list.sh
+  '';
+
+  doCheck = true;
+
+  doInstallCheck = false;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion { package = qman; };
+  };
+
+  meta = {
+    description = "Modern TUI man page viewer";
+    homepage = "https://github.com/plp13/qman";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.kpbaks ];
+    mainProgram = "qman";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be7f042314fa..9da168ff9275 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16212,4 +16212,8 @@ with pkgs;
   davis = callPackage ../by-name/da/davis/package.nix {
     php = php83; # https://github.com/tchapi/davis/issues/195
   };
+
+  qman = callPackage ../by-name/qm/qman/package.nix {
+    cogapp = python3Packages.cogapp;
+  };
 }
