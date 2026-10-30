From: "Connor Grady" <connor.grady@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.python-mpv-jsonipc: enable tests
Date: Fri, 30 Oct 2026 15:50:01 +0000
Message-ID: <581026.patch.e020f3a9b770@nixpkgs.nixlore.dev>
In-Reply-To: <581026@nixpkgs.nixlore.dev>
References: <581026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581026/commits/e020f3a9b770deb15ce08dd63b0b2f26b0130524
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-mpv-jsonipc/default.nix  | 14 +++++++++++---
 pkgs/top-level/python-packages.nix                 |  4 +++-
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
index fc7588ce9bbd..36532528caf1 100644
--- a/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
+++ b/pkgs/development/python-modules/python-mpv-jsonipc/default.nix
@@ -2,9 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  mpv,
   setuptools,
+  stdenvNoCC,
+  unittestCheckHook,
 }:
-
 buildPythonPackage (finalAttrs: {
   pname = "python-mpv-jsonipc";
   version = "1.5.0";
@@ -19,8 +21,14 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  # 'mpv-jsonipc' does not have any tests
-  doCheck = false;
+  nativeCheckInputs = [ unittestCheckHook ] ++ lib.optional (!stdenvNoCC.hostPlatform.isDarwin) mpv;
+
+  unittestFlags = [
+    "--start-directory=tests"
+    "--verbose"
+  ];
+
+  env.REQUIRE_MPV = !stdenvNoCC.hostPlatform.isDarwin;
 
   pythonImportsCheck = [ "python_mpv_jsonipc" ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f208631ba376..590066896b97 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17203,7 +17203,9 @@ self: super: with self; {
 
   python-mpd2 = callPackage ../development/python-modules/python-mpd2 { };
 
-  python-mpv-jsonipc = callPackage ../development/python-modules/python-mpv-jsonipc { };
+  python-mpv-jsonipc = callPackage ../development/python-modules/python-mpv-jsonipc {
+    inherit (pkgs) mpv;
+  };
 
   python-multipart = callPackage ../development/python-modules/python-multipart { };
 
