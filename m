From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] minio: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:09 +0000
Message-ID: <486114.patch.668e70643ceb@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/668e70643cebec02252a59e4c8471e76cab1fe79
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/mi/minio/package.nix | 78 +++++++++++++++++++++++++++++++
 pkgs/servers/minio/default.nix    | 78 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 78 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/mi/minio/package.nix
 delete mode 100644 pkgs/servers/minio/default.nix

diff --git a/pkgs/by-name/mi/minio/package.nix b/pkgs/by-name/mi/minio/package.nix
new file mode 100644
index 000000000000..199e68f5ff9e
--- /dev/null
+++ b/pkgs/by-name/mi/minio/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  nixosTests,
+}:
+
+let
+  # The web client verifies, that the server version is a valid datetime string:
+  # https://github.com/minio/minio/blob/3a0e7347cad25c60b2e51ff3194588b34d9e424c/browser/app/js/web.js#L51-L53
+  #
+  # Example:
+  #   versionToTimestamp "2021-04-22T15-44-28Z"
+  #   => "2021-04-22T15:44:28Z"
+  versionToTimestamp =
+    version:
+    let
+      splitTS = builtins.elemAt (builtins.split "(.*)(T.*)" version) 1;
+    in
+    builtins.concatStringsSep "" [
+      (builtins.elemAt splitTS 0)
+      (builtins.replaceStrings [ "-" ] [ ":" ] (builtins.elemAt splitTS 1))
+    ];
+
+  # CopyrightYear will be printed to the CLI UI.
+  # Example:
+  #   versionToYear "2021-04-22T15-44-28Z"
+  #   => "2021"
+  versionToYear = version: builtins.elemAt (lib.splitString "-" version) 0;
+in
+buildGoModule (finalAttrs: {
+  pname = "minio";
+  version = "2025-10-15T17-29-55Z";
+
+  src = fetchFromGitHub {
+    owner = "minio";
+    repo = "minio";
+    rev = "RELEASE.${finalAttrs.version}";
+    hash = "sha256-HbjmCJYkWyRRHKriLP6QohaXYLk3QEVfi32Krq3ujjo=";
+  };
+
+  vendorHash = "sha256-BFnTJE9QFWmPsx90hDTG8MusdnwaBPYJxM5bCFk3hew=";
+
+  doCheck = false;
+
+  subPackages = [ "." ];
+
+  env.CGO_ENABLED = 0;
+
+  tags = [ "kqueue" ];
+
+  ldflags =
+    let
+      t = "github.com/minio/minio/cmd";
+    in
+    [
+      "-s"
+      "-w"
+      "-X ${t}.Version=${versionToTimestamp finalAttrs.version}"
+      "-X ${t}.CopyrightYear=${versionToYear finalAttrs.version}"
+      "-X ${t}.ReleaseTag=RELEASE.${finalAttrs.version}"
+      "-X ${t}.CommitID=${finalAttrs.src.rev}"
+    ];
+
+  passthru.tests.minio = nixosTests.minio;
+
+  meta = {
+    homepage = "https://www.minio.io/";
+    description = "S3-compatible object storage server";
+    changelog = "https://github.com/minio/minio/releases/tag/RELEASE.${finalAttrs.version}";
+    maintainers = with lib.maintainers; [
+      bachp
+      ryan4yin
+    ];
+    license = lib.licenses.agpl3Plus;
+    mainProgram = "minio";
+  };
+})
diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
deleted file mode 100644
index 69c99f1ef9e8..000000000000
--- a/pkgs/servers/minio/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  nixosTests,
-}:
-
-let
-  # The web client verifies, that the server version is a valid datetime string:
-  # https://github.com/minio/minio/blob/3a0e7347cad25c60b2e51ff3194588b34d9e424c/browser/app/js/web.js#L51-L53
-  #
-  # Example:
-  #   versionToTimestamp "2021-04-22T15-44-28Z"
-  #   => "2021-04-22T15:44:28Z"
-  versionToTimestamp =
-    version:
-    let
-      splitTS = builtins.elemAt (builtins.split "(.*)(T.*)" version) 1;
-    in
-    builtins.concatStringsSep "" [
-      (builtins.elemAt splitTS 0)
-      (builtins.replaceStrings [ "-" ] [ ":" ] (builtins.elemAt splitTS 1))
-    ];
-
-  # CopyrightYear will be printed to the CLI UI.
-  # Example:
-  #   versionToYear "2021-04-22T15-44-28Z"
-  #   => "2021"
-  versionToYear = version: builtins.elemAt (lib.splitString "-" version) 0;
-in
-buildGoModule rec {
-  pname = "minio";
-  version = "2025-10-15T17-29-55Z";
-
-  src = fetchFromGitHub {
-    owner = "minio";
-    repo = "minio";
-    rev = "RELEASE.${version}";
-    hash = "sha256-HbjmCJYkWyRRHKriLP6QohaXYLk3QEVfi32Krq3ujjo=";
-  };
-
-  vendorHash = "sha256-BFnTJE9QFWmPsx90hDTG8MusdnwaBPYJxM5bCFk3hew=";
-
-  doCheck = false;
-
-  subPackages = [ "." ];
-
-  env.CGO_ENABLED = 0;
-
-  tags = [ "kqueue" ];
-
-  ldflags =
-    let
-      t = "github.com/minio/minio/cmd";
-    in
-    [
-      "-s"
-      "-w"
-      "-X ${t}.Version=${versionToTimestamp version}"
-      "-X ${t}.CopyrightYear=${versionToYear version}"
-      "-X ${t}.ReleaseTag=RELEASE.${version}"
-      "-X ${t}.CommitID=${src.rev}"
-    ];
-
-  passthru.tests.minio = nixosTests.minio;
-
-  meta = {
-    homepage = "https://www.minio.io/";
-    description = "S3-compatible object storage server";
-    changelog = "https://github.com/minio/minio/releases/tag/RELEASE.${version}";
-    maintainers = with lib.maintainers; [
-      bachp
-      ryan4yin
-    ];
-    license = lib.licenses.agpl3Plus;
-    mainProgram = "minio";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d02d132978f9..6eaf5d77c5af 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8332,8 +8332,6 @@ with pkgs;
     ];
   };
 
-  minio = callPackage ../servers/minio { };
-
   mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
 
   moodle = callPackage ../servers/web-apps/moodle { };
