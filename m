From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] {esbuild,esbuild_netlify}: move to by-name
Date: Sat, 30 May 2026 21:26:28 +0000
Message-ID: <526132.patch.daefd0481a05@nixpkgs.nixlore.dev>
In-Reply-To: <526132@nixpkgs.nixlore.dev>
References: <526132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526132/commits/daefd0481a05c9409de81aaeed0869289676121b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ad0f7fbbe5847ca6c57e589d4b28d20b2176a134)
---
 pkgs/by-name/es/esbuild/package.nix         | 38 +++++++++++++++++++++
 pkgs/by-name/es/esbuild_netlify/package.nix | 34 ++++++++++++++++++
 pkgs/development/tools/esbuild/default.nix  | 38 ---------------------
 pkgs/development/tools/esbuild/netlify.nix  | 34 ------------------
 pkgs/top-level/all-packages.nix             |  4 ---
 5 files changed, 72 insertions(+), 76 deletions(-)
 create mode 100644 pkgs/by-name/es/esbuild/package.nix
 create mode 100644 pkgs/by-name/es/esbuild_netlify/package.nix
 delete mode 100644 pkgs/development/tools/esbuild/default.nix
 delete mode 100644 pkgs/development/tools/esbuild/netlify.nix

diff --git a/pkgs/by-name/es/esbuild/package.nix b/pkgs/by-name/es/esbuild/package.nix
new file mode 100644
index 000000000000..75ce933d6998
--- /dev/null
+++ b/pkgs/by-name/es/esbuild/package.nix
@@ -0,0 +1,38 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule rec {
+  pname = "esbuild";
+  version = "0.27.2";
+
+  src = fetchFromGitHub {
+    owner = "evanw";
+    repo = "esbuild";
+    rev = "v${version}";
+    hash = "sha256-JbJB3F1NQlmA5d0rdsLm4RVD24OPdV4QXpxW8VWbESA=";
+  };
+
+  vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+
+  subPackages = [ "cmd/esbuild" ];
+
+  ldflags = [
+    "-s"
+    "-w"
+  ];
+
+  meta = {
+    description = "Extremely fast JavaScript bundler";
+    homepage = "https://esbuild.github.io";
+    changelog = "https://github.com/evanw/esbuild/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      lucus16
+      undefined-moe
+    ];
+    mainProgram = "esbuild";
+  };
+}
diff --git a/pkgs/by-name/es/esbuild_netlify/package.nix b/pkgs/by-name/es/esbuild_netlify/package.nix
new file mode 100644
index 000000000000..d0d18dbf5af8
--- /dev/null
+++ b/pkgs/by-name/es/esbuild_netlify/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  netlify-cli,
+}:
+
+buildGoModule {
+  pname = "esbuild";
+  version = "0.14.39";
+
+  src = fetchFromGitHub {
+    owner = "netlify";
+    repo = "esbuild";
+    rev = "5faa7ad54c99a953d05c06819298d2b6f8c82d80";
+    sha256 = "pYiwGjgFMclPYTW0Qml7Pr/knT1gywUAGANra5aojYM=";
+  };
+
+  vendorHash = "sha256-QPkBR+FscUc3jOvH7olcGUhM6OW4vxawmNJuRQxPuGs=";
+
+  passthru = {
+    tests = {
+      inherit netlify-cli;
+    };
+  };
+
+  meta = {
+    description = "Fork of esbuild maintained by netlify";
+    homepage = "https://github.com/netlify/esbuild";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ roberth ];
+    mainProgram = "esbuild";
+  };
+}
diff --git a/pkgs/development/tools/esbuild/default.nix b/pkgs/development/tools/esbuild/default.nix
deleted file mode 100644
index 75ce933d6998..000000000000
--- a/pkgs/development/tools/esbuild/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  buildGoModule,
-  fetchFromGitHub,
-  lib,
-}:
-
-buildGoModule rec {
-  pname = "esbuild";
-  version = "0.27.2";
-
-  src = fetchFromGitHub {
-    owner = "evanw";
-    repo = "esbuild";
-    rev = "v${version}";
-    hash = "sha256-JbJB3F1NQlmA5d0rdsLm4RVD24OPdV4QXpxW8VWbESA=";
-  };
-
-  vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-
-  subPackages = [ "cmd/esbuild" ];
-
-  ldflags = [
-    "-s"
-    "-w"
-  ];
-
-  meta = {
-    description = "Extremely fast JavaScript bundler";
-    homepage = "https://esbuild.github.io";
-    changelog = "https://github.com/evanw/esbuild/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      lucus16
-      undefined-moe
-    ];
-    mainProgram = "esbuild";
-  };
-}
diff --git a/pkgs/development/tools/esbuild/netlify.nix b/pkgs/development/tools/esbuild/netlify.nix
deleted file mode 100644
index d0d18dbf5af8..000000000000
--- a/pkgs/development/tools/esbuild/netlify.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  netlify-cli,
-}:
-
-buildGoModule {
-  pname = "esbuild";
-  version = "0.14.39";
-
-  src = fetchFromGitHub {
-    owner = "netlify";
-    repo = "esbuild";
-    rev = "5faa7ad54c99a953d05c06819298d2b6f8c82d80";
-    sha256 = "pYiwGjgFMclPYTW0Qml7Pr/knT1gywUAGANra5aojYM=";
-  };
-
-  vendorHash = "sha256-QPkBR+FscUc3jOvH7olcGUhM6OW4vxawmNJuRQxPuGs=";
-
-  passthru = {
-    tests = {
-      inherit netlify-cli;
-    };
-  };
-
-  meta = {
-    description = "Fork of esbuild maintained by netlify";
-    homepage = "https://github.com/netlify/esbuild";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ roberth ];
-    mainProgram = "esbuild";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f3a2abad50d9..237d9282846f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1466,10 +1466,6 @@ with pkgs;
 
   dkimpy = with python3Packages; toPythonApplication dkimpy;
 
-  esbuild = callPackage ../development/tools/esbuild { };
-
-  esbuild_netlify = callPackage ../development/tools/esbuild/netlify.nix { };
-
   libfx2 = with python3Packages; toPythonApplication fx2;
 
   foxdot = with python3Packages; toPythonApplication foxdot;
