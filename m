From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dynarmic.mcl: move to by-name
Date: Thu, 29 Jan 2026 17:50:11 +0000
Message-ID: <485097.patch.eaca38d333e9@nixpkgs.nixlore.dev>
In-Reply-To: <485097@nixpkgs.nixlore.dev>
References: <485097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485097/commits/eaca38d333e951285a7b4139a1fa1db5674e4371
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/dy/dynarmic/package.nix          | 36 +--------------
 .../mc/mcl-cpp-utility-lib/package.nix        | 46 +++++++++++++++++++
 2 files changed, 48 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix

diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 73829a7669cb..29594ac450db 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -14,38 +14,8 @@
   azahar,
   darwin,
   oaknut,
+  mcl-cpp-utility-lib,
 }:
-let
-  mcl = stdenv.mkDerivation {
-    pname = "mcl";
-    version = "0.1.13-unstable-2025-03-16";
-
-    src = fetchFromGitHub {
-      owner = "azahar-emu";
-      repo = "mcl";
-      rev = "7b08d83418f628b800dfac1c9a16c3f59036fbad";
-      hash = "sha256-uTOiOlMzKbZSjKjtVSqFU+9m8v8horoCq3wL0O2E8sI=";
-    };
-
-    nativeBuildInputs = [
-      cmake
-      ninja
-    ];
-
-    buildInputs = [
-      fmt
-    ];
-
-    checkInputs = [
-      catch2_3
-    ];
-
-    doCheck = true;
-    checkPhase = ''
-      tests/mcl-tests
-    '';
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynarmic";
   version = "6.7.0-unstable-2025-03-16";
@@ -78,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     robin-map
-    mcl
+    mcl-cpp-utility-lib
     fmt
   ]
   ++ lib.optionals stdenv.hostPlatform.isAarch64 [
@@ -107,8 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
 
   passthru = {
-    inherit mcl;
-
     updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
     tests = { inherit azahar; };
   };
diff --git a/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
new file mode 100644
index 000000000000..20976f2c3e2b
--- /dev/null
+++ b/pkgs/by-name/mc/mcl-cpp-utility-lib/package.nix
@@ -0,0 +1,46 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  fmt,
+  catch2_3,
+}:
+stdenv.mkDerivation {
+  pname = "mcl";
+  version = "0.1.13-unstable-2025-03-16";
+
+  src = fetchFromGitHub {
+    owner = "azahar-emu";
+    repo = "mcl";
+    rev = "7b08d83418f628b800dfac1c9a16c3f59036fbad";
+    hash = "sha256-uTOiOlMzKbZSjKjtVSqFU+9m8v8horoCq3wL0O2E8sI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  buildInputs = [
+    fmt
+  ];
+
+  checkInputs = [
+    catch2_3
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    tests/mcl-tests
+  '';
+
+  meta = {
+    description = "Collection of C++20 utilities which is common to a number of merry's projects";
+    homepage = "https://github.com/azahar-emu/mcl";
+    maintainers = with lib.maintainers; [ marcin-serwin ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
