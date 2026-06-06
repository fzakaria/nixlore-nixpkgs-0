From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {cni-plugin-,}flannel: move to by-name
Date: Sat, 06 Jun 2026 19:12:57 +0000
Message-ID: <528909.patch.3e6ab71fb1a0@nixpkgs.nixlore.dev>
In-Reply-To: <528909@nixpkgs.nixlore.dev>
References: <528909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528909/commits/3e6ab71fb1a0c095e06304c29dd7249c94d076b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 066af291c44f8246efee7863fe1c75d66813b6f8)
---
 .../by-name/cn/cni-plugin-flannel/package.nix | 49 +++++++++++++++++++
 pkgs/by-name/fl/flannel/package.nix           | 39 +++++++++++++++
 pkgs/tools/networking/flannel/default.nix     | 39 ---------------
 pkgs/tools/networking/flannel/plugin.nix      | 49 -------------------
 pkgs/top-level/all-packages.nix               |  3 --
 5 files changed, 88 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/cn/cni-plugin-flannel/package.nix
 create mode 100644 pkgs/by-name/fl/flannel/package.nix
 delete mode 100644 pkgs/tools/networking/flannel/default.nix
 delete mode 100644 pkgs/tools/networking/flannel/plugin.nix

diff --git a/pkgs/by-name/cn/cni-plugin-flannel/package.nix b/pkgs/by-name/cn/cni-plugin-flannel/package.nix
new file mode 100644
index 000000000000..f838aa3c82c1
--- /dev/null
+++ b/pkgs/by-name/cn/cni-plugin-flannel/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cni-plugin-flannel";
+  version = "1.9.1-flannel1";
+
+  src = fetchFromGitHub {
+    owner = "flannel-io";
+    repo = "cni-plugin";
+    rev = "v${version}";
+    sha256 = "sha256-iCSYr7S4oC8a5ijBgqMO/Gn0x/2had372Tx7lkg+X9I=";
+  };
+
+  vendorHash = "sha256-PVkhwoGepRhD6VFJxhPA2tZ+zOkhQw0aI2yIWVYQnz8=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.Version=${version}"
+    "-X main.Commit=${version}"
+    "-X main.Program=flannel"
+  ];
+
+  postInstall = ''
+    mv $out/bin/cni-plugin $out/bin/flannel
+  '';
+
+  doCheck = false;
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    $out/bin/flannel 2>&1 | fgrep -q $version
+    runHook postInstallCheck
+  '';
+
+  meta = {
+    description = "Network fabric for containers designed to work in conjunction with flannel";
+    mainProgram = "flannel";
+    homepage = "https://github.com/flannel-io/cni-plugin/";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ abbe ];
+  };
+}
diff --git a/pkgs/by-name/fl/flannel/package.nix b/pkgs/by-name/fl/flannel/package.nix
new file mode 100644
index 000000000000..ab3a435eb0fe
--- /dev/null
+++ b/pkgs/by-name/fl/flannel/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+buildGoModule rec {
+  pname = "flannel";
+  version = "0.28.4";
+  rev = "v${version}";
+
+  vendorHash = "sha256-dn5XNwD3OPLrppxCM+B50uetBxLIuvFZUFZfWR/lCoY=";
+
+  src = fetchFromGitHub {
+    inherit rev;
+    owner = "flannel-io";
+    repo = "flannel";
+    sha256 = "sha256-lrT2rbMzE9Kx4s84TdSs6GdeWfbaJA0PeweoLJ5ZvR0=";
+  };
+
+  ldflags = [ "-X github.com/flannel-io/flannel/pkg/version.Version=${rev}" ];
+
+  # TestRouteCache/TestV6RouteCache fail with "Failed to create newns: operation not permitted"
+  doCheck = false;
+
+  passthru.tests = { inherit (nixosTests) flannel; };
+
+  meta = {
+    description = "Network fabric for containers, designed for Kubernetes";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/flannel-io/flannel";
+    maintainers = with lib.maintainers; [
+      johanot
+    ];
+    platforms = with lib.platforms; linux;
+    mainProgram = "flannel";
+  };
+}
diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
deleted file mode 100644
index ab3a435eb0fe..000000000000
--- a/pkgs/tools/networking/flannel/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-buildGoModule rec {
-  pname = "flannel";
-  version = "0.28.4";
-  rev = "v${version}";
-
-  vendorHash = "sha256-dn5XNwD3OPLrppxCM+B50uetBxLIuvFZUFZfWR/lCoY=";
-
-  src = fetchFromGitHub {
-    inherit rev;
-    owner = "flannel-io";
-    repo = "flannel";
-    sha256 = "sha256-lrT2rbMzE9Kx4s84TdSs6GdeWfbaJA0PeweoLJ5ZvR0=";
-  };
-
-  ldflags = [ "-X github.com/flannel-io/flannel/pkg/version.Version=${rev}" ];
-
-  # TestRouteCache/TestV6RouteCache fail with "Failed to create newns: operation not permitted"
-  doCheck = false;
-
-  passthru.tests = { inherit (nixosTests) flannel; };
-
-  meta = {
-    description = "Network fabric for containers, designed for Kubernetes";
-    license = lib.licenses.asl20;
-    homepage = "https://github.com/flannel-io/flannel";
-    maintainers = with lib.maintainers; [
-      johanot
-    ];
-    platforms = with lib.platforms; linux;
-    mainProgram = "flannel";
-  };
-}
diff --git a/pkgs/tools/networking/flannel/plugin.nix b/pkgs/tools/networking/flannel/plugin.nix
deleted file mode 100644
index f838aa3c82c1..000000000000
--- a/pkgs/tools/networking/flannel/plugin.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "cni-plugin-flannel";
-  version = "1.9.1-flannel1";
-
-  src = fetchFromGitHub {
-    owner = "flannel-io";
-    repo = "cni-plugin";
-    rev = "v${version}";
-    sha256 = "sha256-iCSYr7S4oC8a5ijBgqMO/Gn0x/2had372Tx7lkg+X9I=";
-  };
-
-  vendorHash = "sha256-PVkhwoGepRhD6VFJxhPA2tZ+zOkhQw0aI2yIWVYQnz8=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X main.Version=${version}"
-    "-X main.Commit=${version}"
-    "-X main.Program=flannel"
-  ];
-
-  postInstall = ''
-    mv $out/bin/cni-plugin $out/bin/flannel
-  '';
-
-  doCheck = false;
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/flannel 2>&1 | fgrep -q $version
-    runHook postInstallCheck
-  '';
-
-  meta = {
-    description = "Network fabric for containers designed to work in conjunction with flannel";
-    mainProgram = "flannel";
-    homepage = "https://github.com/flannel-io/cni-plugin/";
-    license = lib.licenses.asl20;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ abbe ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f28f828bce33..be41f8c78dc8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2186,9 +2186,6 @@ with pkgs;
 
   fcitx5-lua = callPackage ../tools/inputmethods/fcitx5/fcitx5-lua.nix { lua = lua5_3; };
 
-  flannel = callPackage ../tools/networking/flannel { };
-  cni-plugin-flannel = callPackage ../tools/networking/flannel/plugin.nix { };
-
   flatpak-builder = callPackage ../development/tools/flatpak-builder {
     binutils = binutils-unwrapped;
   };
