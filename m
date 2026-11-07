From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] docker-compose: move to by-name
Date: Sat, 07 Nov 2026 17:48:23 +0000
Message-ID: <584605.patch.c690196c48e2@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/c690196c48e28b1b90bcaec5fe4a26f84481bce3
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1393d7ec99be1c0d15d32daf77e3ea015ffec6eb)
---
 .../virtualization/docker/compose.nix         | 54 -------------------
 .../cli-system-plugin-dir-from-env.patch      | 31 +++++++++++
 pkgs/by-name/do/docker-compose/package.nix    | 54 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 4 files changed, 85 insertions(+), 55 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/docker/compose.nix
 create mode 100644 pkgs/by-name/do/docker-compose/cli-system-plugin-dir-from-env.patch
 create mode 100644 pkgs/by-name/do/docker-compose/package.nix

diff --git a/pkgs/applications/virtualization/docker/compose.nix b/pkgs/applications/virtualization/docker/compose.nix
deleted file mode 100644
index f924baad13bf..000000000000
--- a/pkgs/applications/virtualization/docker/compose.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-  nix-update-script,
-}:
-buildGoModule (finalAttrs: {
-  pname = "docker-compose";
-  version = "5.5.1";
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "docker";
-    repo = "compose";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-f4lIO9zSONHSQoZy80NSg3pcXyDfT5GXRcB3RkXC9sw=";
-  };
-
-  vendorHash = "sha256-8I+gPz7gdNKjuqLi0AnW4NjaONKxoYIhHZR064QYt6g=";
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  modPostBuild = ''
-    patch -d vendor/github.com/docker/cli/ -p1 < ${./cli-system-plugin-dir-from-env.patch}
-  '';
-
-  ldflags = [
-    "-X github.com/docker/compose/v5/internal.Version=${finalAttrs.version}"
-    "-s"
-  ];
-
-  doCheck = false;
-  doInstallCheck = true;
-  installPhase = ''
-    runHook preInstall
-    install -D $GOPATH/bin/cmd $out/libexec/docker/cli-plugins/docker-compose
-
-    mkdir -p $out/bin
-    ln -s $out/libexec/docker/cli-plugins/docker-compose $out/bin/docker-compose
-    runHook postInstall
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Docker CLI plugin to define and run multi-container applications with Docker";
-    mainProgram = "docker-compose";
-    homepage = "https://github.com/docker/compose";
-    changelog = "https://github.com/docker/compose/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ airone01 ];
-  };
-})
diff --git a/pkgs/by-name/do/docker-compose/cli-system-plugin-dir-from-env.patch b/pkgs/by-name/do/docker-compose/cli-system-plugin-dir-from-env.patch
new file mode 100644
index 000000000000..4e0705df3b2d
--- /dev/null
+++ b/pkgs/by-name/do/docker-compose/cli-system-plugin-dir-from-env.patch
@@ -0,0 +1,31 @@
+diff --git a/cli-plugins/manager/manager_unix.go b/cli-plugins/manager/manager_unix.go
+index f546dc3849..5e3ae08dbc 100644
+--- a/cli-plugins/manager/manager_unix.go
++++ b/cli-plugins/manager/manager_unix.go
+@@ -2,6 +2,11 @@
+ 
+ package manager
+ 
++import (
++	"os"
++	"path/filepath"
++)
++
+ // defaultSystemPluginDirs are the platform-specific locations to search
+ // for plugins in order of preference.
+ //
+@@ -12,9 +17,8 @@
+ // 3. Platform-specific defaultSystemPluginDirs (as defined below).
+ //
+ // [ConfigFile.CLIPluginsExtraDirs]: https://pkg.go.dev/github.com/docker/cli@v26.1.4+incompatible/cli/config/configfile#ConfigFile.CLIPluginsExtraDirs
+-var defaultSystemPluginDirs = []string{
+-	"/usr/local/lib/docker/cli-plugins",
+-	"/usr/local/libexec/docker/cli-plugins",
+-	"/usr/lib/docker/cli-plugins",
+-	"/usr/libexec/docker/cli-plugins",
++var defaultSystemPluginDirs []string
++
++func init() {
++	defaultSystemPluginDirs = filepath.SplitList(os.Getenv("DOCKER_CLI_PLUGIN_DIRS"))
+ }
+
diff --git a/pkgs/by-name/do/docker-compose/package.nix b/pkgs/by-name/do/docker-compose/package.nix
new file mode 100644
index 000000000000..f924baad13bf
--- /dev/null
+++ b/pkgs/by-name/do/docker-compose/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+  nix-update-script,
+}:
+buildGoModule (finalAttrs: {
+  pname = "docker-compose";
+  version = "5.5.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "docker";
+    repo = "compose";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-f4lIO9zSONHSQoZy80NSg3pcXyDfT5GXRcB3RkXC9sw=";
+  };
+
+  vendorHash = "sha256-8I+gPz7gdNKjuqLi0AnW4NjaONKxoYIhHZR064QYt6g=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  modPostBuild = ''
+    patch -d vendor/github.com/docker/cli/ -p1 < ${./cli-system-plugin-dir-from-env.patch}
+  '';
+
+  ldflags = [
+    "-X github.com/docker/compose/v5/internal.Version=${finalAttrs.version}"
+    "-s"
+  ];
+
+  doCheck = false;
+  doInstallCheck = true;
+  installPhase = ''
+    runHook preInstall
+    install -D $GOPATH/bin/cmd $out/libexec/docker/cli-plugins/docker-compose
+
+    mkdir -p $out/bin
+    ln -s $out/libexec/docker/cli-plugins/docker-compose $out/bin/docker-compose
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Docker CLI plugin to define and run multi-container applications with Docker";
+    mainProgram = "docker-compose";
+    homepage = "https://github.com/docker/compose";
+    changelog = "https://github.com/docker/compose/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ airone01 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3430803a582..675f81dea6a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8918,7 +8918,6 @@ with pkgs;
     callPackage ../applications/networking/cluster/docker-machine/hyperkit.nix
       { };
   docker-buildx = callPackage ../applications/virtualization/docker/buildx.nix { };
-  docker-compose = callPackage ../applications/virtualization/docker/compose.nix { };
   docker-sbom = callPackage ../applications/virtualization/docker/sbom.nix { };
 
   drawpile-server-headless = drawpile.override {
