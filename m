From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] dynarmic.oaknut: move to by-name
Date: Thu, 29 Jan 2026 17:50:09 +0000
Message-ID: <485097.patch.dca0b55ea878@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097/commits/dca0b55ea87853b96d4931e6a9c663c9c871e73f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/dy/dynarmic/package.nix | 20 ++----------------
 pkgs/by-name/oa/oaknut/package.nix   | 31 ++++++++++++++++++++++++++++
 2 files changed, 33 insertions(+), 18 deletions(-)
 create mode 100644 pkgs/by-name/oa/oaknut/package.nix

diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 800e38b15588..73829a7669cb 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -13,25 +13,9 @@
   nix-update-script,
   azahar,
   darwin,
+  oaknut,
 }:
 let
-  oaknut = stdenv.mkDerivation {
-    pname = "oaknut";
-    version = "1.2.2-unstable-2024-03-01";
-
-    src = fetchFromGitHub {
-      owner = "merryhime";
-      repo = "oaknut";
-      rev = "94c726ce0338b054eb8cb5ea91de8fe6c19f4392";
-      hash = "sha256-IhP/110NGN42/FvpGIEm9MgsSiPYdtD8kNxL0cAWbqM=";
-    };
-
-    nativeBuildInputs = [
-      cmake
-      ninja
-    ];
-  };
-
   mcl = stdenv.mkDerivation {
     pname = "mcl";
     version = "0.1.13-unstable-2025-03-16";
@@ -123,7 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   passthru = {
-    inherit mcl oaknut;
+    inherit mcl;
 
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
     tests = { inherit azahar; };
diff --git a/pkgs/by-name/oa/oaknut/package.nix b/pkgs/by-name/oa/oaknut/package.nix
new file mode 100644
index 000000000000..06985384b415
--- /dev/null
+++ b/pkgs/by-name/oa/oaknut/package.nix
@@ -0,0 +1,31 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+}:
+stdenv.mkDerivation {
+  pname = "oaknut";
+  version = "1.2.2-unstable-2024-03-01";
+
+  src = fetchFromGitHub {
+    owner = "merryhime";
+    repo = "oaknut";
+    rev = "94c726ce0338b054eb8cb5ea91de8fe6c19f4392";
+    hash = "sha256-IhP/110NGN42/FvpGIEm9MgsSiPYdtD8kNxL0cAWbqM=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  meta = {
+    description = "Header-only library that allows one to dynamically assemble code in-memory at runtime";
+    homepage = "https://github.com/merryhime/oaknut";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
