From: "epicrazzmatazz" <epicrazzmatazz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libcoraza: init at 1.7.0
Date: Sat, 26 Sep 2026 01:09:37 +0000
Message-ID: <567023.patch.dbea240316a0@nixpkgs.nixlore.dev>
In-Reply-To: <567023@nixpkgs.nixlore.dev>
References: <567023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567023/commits/dbea240316a0820e9fe08ee1af5e72e6cfbc62c9
X-GitHub-Login: epicrazzmatazz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libcoraza/coraza_test_paths.patch      | 22 +++++++
 pkgs/by-name/li/libcoraza/package.nix         | 66 +++++++++++++++++++
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/li/libcoraza/coraza_test_paths.patch
 create mode 100644 pkgs/by-name/li/libcoraza/package.nix

diff --git a/pkgs/by-name/li/libcoraza/coraza_test_paths.patch b/pkgs/by-name/li/libcoraza/coraza_test_paths.patch
new file mode 100644
index 000000000000..cb7deea3a676
--- /dev/null
+++ b/pkgs/by-name/li/libcoraza/coraza_test_paths.patch
@@ -0,0 +1,22 @@
+diff --git a/internal/operators/inspect_file_test.go b/internal/operators/inspect_file_test.go
+index 82e8ab11..1051889f 100644
+--- a/internal/operators/inspect_file_test.go
++++ b/internal/operators/inspect_file_test.go
+@@ -15,7 +15,7 @@ import (
+ )
+ 
+ func TestInspectFileExitCode(t *testing.T) {
+-	existCommand := "/bin/echo"
++	existCommand := "/build/source/gotest/echo"
+ 	if runtime.GOOS == "windows" {
+ 		existCommand = "C:\\Windows\\system32\\tasklist.exe"
+ 	}
+@@ -49,7 +49,7 @@ func TestInspectFileExitCode(t *testing.T) {
+ }
+ 
+ func TestInspectFileOutput(t *testing.T) {
+-	existCommand := "/bin/echo"
++	existCommand := "/build/source/gotest/echo"
+ 	if runtime.GOOS == "windows" {
+ 		// TODO: Add support for this platform.
+ 		t.Skip("Skipping test on Windows")
diff --git a/pkgs/by-name/li/libcoraza/package.nix b/pkgs/by-name/li/libcoraza/package.nix
new file mode 100644
index 000000000000..1fd4d692e705
--- /dev/null
+++ b/pkgs/by-name/li/libcoraza/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  pkgs,
+
+  writableTmpDirAsHomeHook,
+
+  coreutils,
+
+  libtool,
+  autoconf,
+  automake,
+  go,
+}:
+
+let
+  version = "1.7.0";
+  src = pkgs.fetchFromGitHub {
+    owner = "corazawaf";
+    repo = "libcoraza";
+    rev = "v${version}";
+    hash = "sha256-dEzi9GOiOZezMJYiWe2PzGQwojxnT0DRzX1huuYQ8FY=";
+  };
+  vendoredGoModules =
+    (pkgs.buildGoModule {
+      pname = "libcoraza-go-vendored";
+      inherit version src;
+      vendorHash = "sha256-CJy3ptEDWBSTqwdy0/06oZqSS2ms5qb+CY80ZzBCbk4=";
+      preConfigure = "go get -u github.com/corazawaf/coraza/v3.7.0";
+      # some tests depend on hardcoded /bin/echo
+      doCheck = true;
+      preCheck = ''
+        substituteInPlace internal/operators/inspect_file_test.go --replace-warn "/bin/echo" "${coreutils}/bin/echo"
+      '';
+    }).goModules;
+in
+pkgs.stdenv.mkDerivation (finalAttrs: {
+  pname = "libcoraza";
+  inherit version src;
+
+  nativeBuildInputs = [
+    # go downloads dependencies to homedir by default
+    writableTmpDirAsHomeHook
+    libtool
+    autoconf
+    automake
+    go
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  env.GOFLAGS = "-mod=vendor";
+
+  postUnpack = ''
+    mkdir -p source/vendor/
+    cp -r ${vendoredGoModules}/* source/vendor/
+  '';
+  preConfigure = "./build.sh";
+  preBuild = "patchShebangs tests/check_result.sh";
+
+  meta = {
+    description = "C API for Coraza";
+    homepage = "https://github.com/corazawaf/libcoraza";
+    license = [ lib.licenses.asl20 ];
+  };
+})
