From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] docker-gc: move to by-name
Date: Tue, 08 Sep 2026 15:50:57 +0000
Message-ID: <561309.patch.4c37c8d26224@nixpkgs.nixlore.dev>
In-Reply-To: <561309@nixpkgs.nixlore.dev>
References: <561309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561309/commits/4c37c8d26224fdc315ed76366a37c79b9a878bbc
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/virtualization/docker/gc.nix | 51 -------------------
 pkgs/by-name/do/docker-gc/package.nix         | 51 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 51 insertions(+), 52 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/docker/gc.nix
 create mode 100644 pkgs/by-name/do/docker-gc/package.nix

diff --git a/pkgs/applications/virtualization/docker/gc.nix b/pkgs/applications/virtualization/docker/gc.nix
deleted file mode 100644
index a1c3daacb9d0..000000000000
--- a/pkgs/applications/virtualization/docker/gc.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  makeWrapper,
-  docker,
-  coreutils,
-  procps,
-  gnused,
-  findutils,
-  gnugrep,
-}:
-stdenv.mkDerivation {
-  pname = "docker-gc";
-  version = "0.1.0-unstable-2015-10-05";
-
-  src = fetchFromGitHub {
-    owner = "spotify";
-    repo = "docker-gc";
-    rev = "b0cc52aa3da2e2ac0080794e0be6e674b1f063fc";
-    sha256 = "07wf9yn0f771xkm3x12946x5rp83hxjkd70xgfgy35zvj27wskzm";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp docker-gc $out/bin
-    chmod +x $out/bin/docker-gc
-    wrapProgram $out/bin/docker-gc \
-        --prefix PATH : "${
-          lib.makeBinPath [
-            docker
-            coreutils
-            procps
-            gnused
-            findutils
-            gnugrep
-          ]
-        }"
-  '';
-
-  meta = {
-    description = "Docker garbage collection of containers and images";
-    mainProgram = "docker-gc";
-    license = lib.licenses.asl20;
-    homepage = "https://github.com/spotify/docker-gc";
-    maintainers = [ ];
-    platforms = docker.meta.platforms;
-  };
-}
diff --git a/pkgs/by-name/do/docker-gc/package.nix b/pkgs/by-name/do/docker-gc/package.nix
new file mode 100644
index 000000000000..a1c3daacb9d0
--- /dev/null
+++ b/pkgs/by-name/do/docker-gc/package.nix
@@ -0,0 +1,51 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  makeWrapper,
+  docker,
+  coreutils,
+  procps,
+  gnused,
+  findutils,
+  gnugrep,
+}:
+stdenv.mkDerivation {
+  pname = "docker-gc";
+  version = "0.1.0-unstable-2015-10-05";
+
+  src = fetchFromGitHub {
+    owner = "spotify";
+    repo = "docker-gc";
+    rev = "b0cc52aa3da2e2ac0080794e0be6e674b1f063fc";
+    sha256 = "07wf9yn0f771xkm3x12946x5rp83hxjkd70xgfgy35zvj27wskzm";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp docker-gc $out/bin
+    chmod +x $out/bin/docker-gc
+    wrapProgram $out/bin/docker-gc \
+        --prefix PATH : "${
+          lib.makeBinPath [
+            docker
+            coreutils
+            procps
+            gnused
+            findutils
+            gnugrep
+          ]
+        }"
+  '';
+
+  meta = {
+    description = "Docker garbage collection of containers and images";
+    mainProgram = "docker-gc";
+    license = lib.licenses.asl20;
+    homepage = "https://github.com/spotify/docker-gc";
+    maintainers = [ ];
+    platforms = docker.meta.platforms;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b459bcb65453..b4d7b8ababc7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8373,7 +8373,6 @@ with pkgs;
   docker = docker_29;
   docker-client = docker.override { clientOnly = true; };
 
-  docker-gc = callPackage ../applications/virtualization/docker/gc.nix { };
   docker-buildx = callPackage ../applications/virtualization/docker/buildx.nix { };
 
   drawpile-server-headless = drawpile.override {
