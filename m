From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] docker-sbom: move to by-name
Date: Tue, 08 Sep 2026 15:50:56 +0000
Message-ID: <561309.patch.8ada5d6c9619@nixpkgs.nixlore.dev>
In-Reply-To: <561309@nixpkgs.nixlore.dev>
References: <561309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561309/commits/8ada5d6c96198fabf9257ca2b506572c410dc2de
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../docker/sbom-disable-tests.patch           | 28 ------------
 .../virtualization/docker/sbom.nix            | 45 -------------------
 pkgs/by-name/do/docker-sbom/package.nix       | 45 +++++++++++++++++++
 .../do/docker-sbom/sbom-disable-tests.patch   | 28 ++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 73 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/docker/sbom-disable-tests.patch
 delete mode 100644 pkgs/applications/virtualization/docker/sbom.nix
 create mode 100644 pkgs/by-name/do/docker-sbom/package.nix
 create mode 100644 pkgs/by-name/do/docker-sbom/sbom-disable-tests.patch

diff --git a/pkgs/applications/virtualization/docker/sbom-disable-tests.patch b/pkgs/applications/virtualization/docker/sbom-disable-tests.patch
deleted file mode 100644
index 2bf3116da814..000000000000
--- a/pkgs/applications/virtualization/docker/sbom-disable-tests.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-diff --git a/test/cli/all_formats_expressible_test.go b/test/cli/all_formats_expressible_test.go
-index 3f40a46..5ba04e8 100644
---- a/test/cli/all_formats_expressible_test.go
-+++ b/test/cli/all_formats_expressible_test.go
-@@ -8,7 +8,8 @@ import (
- 	"github.com/anchore/syft/syft"
- )
- 
--func TestAllFormatsExpressible(t *testing.T) {
-+// Disabled because it needs a running docker daemon
-+func disabledTestAllFormatsExpressible(t *testing.T) {
- 	commonAssertions := []traitAssertion{
- 		func(tb testing.TB, stdout, _ string, _ int) {
- 			tb.Helper()
-diff --git a/test/cli/sbom_cmd_test.go b/test/cli/sbom_cmd_test.go
-index 0a0771c..a086c3b 100644
---- a/test/cli/sbom_cmd_test.go
-+++ b/test/cli/sbom_cmd_test.go
-@@ -8,7 +8,8 @@ import (
- 	"github.com/docker/sbom-cli-plugin/internal"
- )
- 
--func TestSBOMCmdFlags(t *testing.T) {
-+// Disabled because it needs a running docker daemon
-+func disabledTestSBOMCmdFlags(t *testing.T) {
- 	hiddenPackagesImage := getFixtureImage(t, "image-hidden-packages")
- 	coverageImage := getFixtureImage(t, "image-pkg-coverage")
- 	tmp := t.TempDir() + "/"
diff --git a/pkgs/applications/virtualization/docker/sbom.nix b/pkgs/applications/virtualization/docker/sbom.nix
deleted file mode 100644
index fddae391f7ed..000000000000
--- a/pkgs/applications/virtualization/docker/sbom.nix
+++ /dev/null
@@ -1,45 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  docker,
-  lib,
-}:
-
-buildGoModule rec {
-  pname = "docker-sbom";
-  version = "0.7.0";
-
-  src = fetchFromGitHub {
-    owner = "docker";
-    repo = "sbom-cli-plugin";
-    rev = "tags/v${version}";
-    hash = "sha256-aKEew/5T4cIc3KiWaBxqFqTki/QSnfSAroZ9iO+orUA=";
-  };
-
-  patches = [
-    # Disable tests that require a docker daemon to be running
-    # in the sandbox
-    ./sbom-disable-tests.patch
-  ];
-
-  vendorHash = "sha256-XPPVAdY2NaasZ9bkf24VWWk3X5pjnryvsErYIWkeekc=";
-
-  nativeBuildInputs = [ docker ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D $GOPATH/bin/sbom-cli-plugin $out/libexec/docker/cli-plugins/docker-sbom
-
-    mkdir -p $out/bin
-    ln -s $out/libexec/docker/cli-plugins/docker-sbom $out/bin/docker-sbom
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Plugin for Docker CLI to support SBOM creation using Syft";
-    mainProgram = "docker-sbom";
-    homepage = "https://github.com/docker/sbom-cli-plugin";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ raboof ];
-  };
-}
diff --git a/pkgs/by-name/do/docker-sbom/package.nix b/pkgs/by-name/do/docker-sbom/package.nix
new file mode 100644
index 000000000000..fddae391f7ed
--- /dev/null
+++ b/pkgs/by-name/do/docker-sbom/package.nix
@@ -0,0 +1,45 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  docker,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "docker-sbom";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "docker";
+    repo = "sbom-cli-plugin";
+    rev = "tags/v${version}";
+    hash = "sha256-aKEew/5T4cIc3KiWaBxqFqTki/QSnfSAroZ9iO+orUA=";
+  };
+
+  patches = [
+    # Disable tests that require a docker daemon to be running
+    # in the sandbox
+    ./sbom-disable-tests.patch
+  ];
+
+  vendorHash = "sha256-XPPVAdY2NaasZ9bkf24VWWk3X5pjnryvsErYIWkeekc=";
+
+  nativeBuildInputs = [ docker ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D $GOPATH/bin/sbom-cli-plugin $out/libexec/docker/cli-plugins/docker-sbom
+
+    mkdir -p $out/bin
+    ln -s $out/libexec/docker/cli-plugins/docker-sbom $out/bin/docker-sbom
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Plugin for Docker CLI to support SBOM creation using Syft";
+    mainProgram = "docker-sbom";
+    homepage = "https://github.com/docker/sbom-cli-plugin";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ raboof ];
+  };
+}
diff --git a/pkgs/by-name/do/docker-sbom/sbom-disable-tests.patch b/pkgs/by-name/do/docker-sbom/sbom-disable-tests.patch
new file mode 100644
index 000000000000..2bf3116da814
--- /dev/null
+++ b/pkgs/by-name/do/docker-sbom/sbom-disable-tests.patch
@@ -0,0 +1,28 @@
+diff --git a/test/cli/all_formats_expressible_test.go b/test/cli/all_formats_expressible_test.go
+index 3f40a46..5ba04e8 100644
+--- a/test/cli/all_formats_expressible_test.go
++++ b/test/cli/all_formats_expressible_test.go
+@@ -8,7 +8,8 @@ import (
+ 	"github.com/anchore/syft/syft"
+ )
+ 
+-func TestAllFormatsExpressible(t *testing.T) {
++// Disabled because it needs a running docker daemon
++func disabledTestAllFormatsExpressible(t *testing.T) {
+ 	commonAssertions := []traitAssertion{
+ 		func(tb testing.TB, stdout, _ string, _ int) {
+ 			tb.Helper()
+diff --git a/test/cli/sbom_cmd_test.go b/test/cli/sbom_cmd_test.go
+index 0a0771c..a086c3b 100644
+--- a/test/cli/sbom_cmd_test.go
++++ b/test/cli/sbom_cmd_test.go
+@@ -8,7 +8,8 @@ import (
+ 	"github.com/docker/sbom-cli-plugin/internal"
+ )
+ 
+-func TestSBOMCmdFlags(t *testing.T) {
++// Disabled because it needs a running docker daemon
++func disabledTestSBOMCmdFlags(t *testing.T) {
+ 	hiddenPackagesImage := getFixtureImage(t, "image-hidden-packages")
+ 	coverageImage := getFixtureImage(t, "image-pkg-coverage")
+ 	tmp := t.TempDir() + "/"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b203b6ffea1..b459bcb65453 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8375,7 +8375,6 @@ with pkgs;
 
   docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
   docker-buildx = callPackage ../applications/virtualization/docker/buildx.nix { };
-  docker-sbom = callPackage ../applications/virtualization/docker/sbom.nix { };
 
   drawpile-server-headless = drawpile.override {
     buildClient = false;
