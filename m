From: "jocim-nix" <joe.susatiyo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] filebrowser-quantum: init at 1.1.0-stable
Date: Wed, 17 Dec 2025 18:56:07 +0000
Message-ID: <471755.patch.b4a1462f9df2@nixpkgs.nixlore.dev>
In-Reply-To: <471755@nixpkgs.nixlore.dev>
References: <471755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471755/commits/b4a1462f9df20a3760dbde5347640a88077587eb
X-GitHub-Login: Denperidge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored by: jocim-nix <joe.susatiyo@gmail.com>
Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 .../fi/filebrowser-quantum/package.nix        | 79 +++++++++++++++++++
 1 file changed, 79 insertions(+)

diff --git a/pkgs/by-name/fi/filebrowser-quantum/package.nix b/pkgs/by-name/fi/filebrowser-quantum/package.nix
index e69de29bb2d1..df9cef0c6285 100644
--- a/pkgs/by-name/fi/filebrowser-quantum/package.nix
+++ b/pkgs/by-name/fi/filebrowser-quantum/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  buildNpmPackage,
+}:
+
+let
+  version = "1.1.0-stable";
+
+  src = fetchFromGitHub {
+    owner = "gtsteffaniak";
+    repo = "filebrowser";
+    tag = "v${version}";
+    hash = "sha256-S3MtqIqmFYDY053HX8yYGxHc6ev0Y8eXbe24TL8PtYQ=";
+  };
+
+  frontend = buildNpmPackage {
+    pname = "filebrowser-quantum-frontend";
+    inherit version src;
+
+    sourceRoot = "${src.name}/frontend";
+    npmDepsHash = "sha256-pJR5m1XrqeHwOADWMnFDtHivaKCBqqdG2O6fWql7ugA=";
+
+    buildPhase = ''
+      runHook preBuild
+
+      npm run build:docker
+
+      runHook postBuild
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out
+      cp -r dist/* $out
+
+      runHook postInstall
+    '';
+  };
+
+in
+buildGoModule {
+  pname = "filebrowser-quantum";
+  inherit version src;
+
+  sourceRoot = "${src.name}/backend";
+
+  vendorHash = "sha256-t4cREfkj+z+EvgXjzqYc8xs0jhTMUZMjcHxkkuuLpZs=";
+
+  preBuild = ''
+    mkdir -p http/embed
+    cp -r ${frontend}/* http/embed/
+  '';
+
+  postInstall = ''
+    mv $out/bin/backend $out/bin/filebrowser-quantum
+  '';
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X github.com/gtsteffaniak/filebrowser/backend/version.CommitSHA=testingCommit"
+    "-X github.com/gtsteffaniak/filebrowser/backend/version.Version=testing"
+  ];
+
+  meta = {
+    description = "Access and manage your files from the web";
+    homepage = "https://github.com/gtsteffaniak/filebrowser";
+    changelog = "https://github.com/gtsteffaniak/filebrowser/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      jocimsus
+      denperidge
+    ];
+    mainProgram = "filebrowser-quantum";
+  };
+}
