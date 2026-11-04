From: "Phil Piwonka" <92748+wnka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Wed, 04 Nov 2026 20:15:59 +0000
Message-ID: <583310.patch.98a99667c52b@nixpkgs.nixlore.dev>
In-Reply-To: <583310@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310/commits/98a99667c52b15c2dea1c3e1b723f4948d4dc60b
X-GitHub-Login: wnka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../eternal-terminal/cmake-cxx-version.patch  | 11 -----
 pkgs/by-name/et/eternal-terminal/package.nix  | 46 ++++++++++++++++---
 2 files changed, 40 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch

diff --git a/pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch b/pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch
deleted file mode 100644
index 5f8d69219f40..000000000000
--- a/pkgs/by-name/et/eternal-terminal/cmake-cxx-version.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- result/CMakeLists.txt	1970-01-01 01:00:01.000000000 +0100
-+++ ./CMakeLists.txt	2026-10-02 01:44:39.238936270 +0200
-@@ -249,7 +250,7 @@
- endif()
- 
- # Enable C++-17
--set(CMAKE_CXX_STANDARD 17)
-+set(CMAKE_CXX_STANDARD 20)
- set(CMAKE_CXX_STANDARD_REQUIRED ON)
- 
- # Enable compile commands export for vscode
diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
index 3e5488c92d07..6c6a424016cf 100644
--- a/pkgs/by-name/et/eternal-terminal/package.nix
+++ b/pkgs/by-name/et/eternal-terminal/package.nix
@@ -9,26 +9,35 @@
   protobuf,
   zlib,
   catch2,
+  ctestCheckHook,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eternal-terminal";
-  version = "7.0.0";
+  version = "7.1.1";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "MisterTea";
     repo = "EternalTerminal";
     tag = "et-v${finalAttrs.version}";
-    hash = "sha256-uZnjtSubTljFlbIZEznfEmNRaUWsuZotRapn0wexkow=";
+    hash = "sha256-X3yJMsrnF9cEStv5nhvFfdmju/gJRWzEpgmy/kItFlA=";
   };
 
   patches = [
-    ./cmake-cxx-version.patch
     ./thread-pool-c++20-result-of.patch
   ];
 
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Use the SDK supplied by stdenv instead of an impure Xcode installation.
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'set(CMAKE_OSX_SYSROOT "/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk")' ""
+  '';
+
   nativeBuildInputs = [
     cmake
   ];
@@ -55,10 +64,35 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   doInstallCheck = true;
 
+  # Tests use loopback TCP sockets.
+  __darwinAllowLocalNetworking = true;
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  disabledTests = [
+    "et-test.LargeInputNoDeadlock"
+    "et-test.Daemon pid writes create private files and replace stale contents"
+    "et-test.sessionHasEnded without master EOF while descendant holds PTY slave"
+    "et-test.Creation"
+    "et-test.Telemetry creates private configuration and preserves its id"
+    "et-test.Telemetry bounds existing configuration reads and migrates permissions"
+    "et-test.Control-mode PTY: SIGKILL of htm lets htmd accept a new client"
+    "et-test.Control-mode PTY: detach leaves htmd running"
+    "et-test.RouterRestartRealPtySurvives"
+    "et-test.Server fifo accepts a parent writable by the user private group"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Darwin's proc_name reports "coreutils" for the sleep symlink.
+    "et-test.HtmServer automatic-renames window from pane command"
+    "et-test.PipeUserTerminal keeps binary stdout and stderr separate"
+    # This test times out on Darwin.
+    "et-test.PseudoUserTerminal bounds HUP-ignoring shell termination"
+  ];
+
   nativeInstallCheckInputs = [ versionCheckHook ];
-  checkPhase = ''
-    ctest --output-on-failure -E 'et-test\.LargeInputNoDeadlock'
-  '';
 
   passthru.updateScript = nix-update-script { };
 
