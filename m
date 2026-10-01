From: "Meow" <github@xela.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plasma-applet-qalculate: init at 0.11.3
Date: Thu, 01 Oct 2026 03:57:01 +0000
Message-ID: <568875.patch.1283ade0bc3b@nixpkgs.nixlore.dev>
In-Reply-To: <568875@nixpkgs.nixlore.dev>
References: <568875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568875/commits/1283ade0bc3b24c1d0aab29551e03ab026648137
X-GitHub-Login: itzTheMeow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pl/plasma-applet-qalculate/package.nix    | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasma-applet-qalculate/package.nix

diff --git a/pkgs/by-name/pl/plasma-applet-qalculate/package.nix b/pkgs/by-name/pl/plasma-applet-qalculate/package.nix
new file mode 100644
index 000000000000..9037831060b0
--- /dev/null
+++ b/pkgs/by-name/pl/plasma-applet-qalculate/package.nix
@@ -0,0 +1,56 @@
+{
+  cmake,
+  ctestCheckHook,
+  fetchFromGitHub,
+  gettext,
+  gtest,
+  kdePackages,
+  lib,
+  libqalculate,
+  mpfr,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "plasma-applet-qalculate";
+  version = "0.11.3";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "dschopf";
+    repo = "plasma-applet-qalculate";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KWdb/TDUuYONU3fbGF5qs9zOzjpz+siDqCMVJlN6NNQ=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    kdePackages.extra-cmake-modules
+    gettext
+    pkg-config
+  ];
+  buildInputs = [
+    kdePackages.ki18n
+    kdePackages.libplasma
+    libqalculate
+    mpfr
+  ];
+  dontWrapQtApps = true;
+
+  doCheck = true;
+  cmakeFlags = [ (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck) ];
+  nativeCheckInputs = [ ctestCheckHook ];
+  checkInputs = [ gtest ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Qalculate applet for plasma desktop";
+    homepage = "https://github.com/dschopf/plasma-applet-qalculate";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ xelacodes ];
+    platforms = lib.platforms.linux;
+  };
+})
