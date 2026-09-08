From: "airone01" <airone01@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] docker-buildx: move to by-name
Date: Tue, 08 Sep 2026 15:50:58 +0000
Message-ID: <561309.patch.212d76d06b79@nixpkgs.nixlore.dev>
In-Reply-To: <561309@nixpkgs.nixlore.dev>
References: <561309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561309/commits/212d76d06b79bba54f1c4017c08039949149214f
X-GitHub-Login: airone01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../virtualization/docker/buildx.nix          | 48 -------------------
 pkgs/by-name/do/docker-buildx/package.nix     | 48 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 48 insertions(+), 50 deletions(-)
 delete mode 100644 pkgs/applications/virtualization/docker/buildx.nix
 create mode 100644 pkgs/by-name/do/docker-buildx/package.nix

diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
deleted file mode 100644
index 10ec200adc03..000000000000
--- a/pkgs/applications/virtualization/docker/buildx.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "docker-buildx";
-  version = "0.35.0";
-
-  src = fetchFromGitHub {
-    owner = "docker";
-    repo = "buildx";
-    rev = "v${version}";
-    hash = "sha256-Q4f7tejn0LO4eiEq+ske53WJ1oe5JxtCVZA2Im+7dv8=";
-  };
-
-  doCheck = false;
-
-  vendorHash = null;
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X github.com/docker/buildx/version.Package=github.com/docker/buildx"
-    "-X github.com/docker/buildx/version.Version=v${version}"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx
-
-    mkdir -p $out/bin
-    ln -s $out/libexec/docker/cli-plugins/docker-buildx $out/bin/docker-buildx
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Docker CLI plugin for extended build capabilities with BuildKit";
-    mainProgram = "docker-buildx";
-    homepage = "https://github.com/docker/buildx";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      ivan-babrou
-      developer-guy
-    ];
-  };
-}
diff --git a/pkgs/by-name/do/docker-buildx/package.nix b/pkgs/by-name/do/docker-buildx/package.nix
new file mode 100644
index 000000000000..10ec200adc03
--- /dev/null
+++ b/pkgs/by-name/do/docker-buildx/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "docker-buildx";
+  version = "0.35.0";
+
+  src = fetchFromGitHub {
+    owner = "docker";
+    repo = "buildx";
+    rev = "v${version}";
+    hash = "sha256-Q4f7tejn0LO4eiEq+ske53WJ1oe5JxtCVZA2Im+7dv8=";
+  };
+
+  doCheck = false;
+
+  vendorHash = null;
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X github.com/docker/buildx/version.Package=github.com/docker/buildx"
+    "-X github.com/docker/buildx/version.Version=v${version}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D $GOPATH/bin/buildx $out/libexec/docker/cli-plugins/docker-buildx
+
+    mkdir -p $out/bin
+    ln -s $out/libexec/docker/cli-plugins/docker-buildx $out/bin/docker-buildx
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Docker CLI plugin for extended build capabilities with BuildKit";
+    mainProgram = "docker-buildx";
+    homepage = "https://github.com/docker/buildx";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      ivan-babrou
+      developer-guy
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b4d7b8ababc7..74dd2eea29cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8373,8 +8373,6 @@ with pkgs;
   docker = docker_29;
   docker-client = docker.override { clientOnly = true; };
 
-  docker-buildx = callPackage ../applications/virtualization/docker/buildx.nix { };
-
   drawpile-server-headless = drawpile.override {
     buildClient = false;
     buildServerGui = false;
