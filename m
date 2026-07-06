From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gamespy-sdk: init at 2.06-unstable-2024-12-22
Date: Mon, 06 Jul 2026 02:20:40 +0000
Message-ID: <538845.patch.e754e466904c@nixpkgs.nixlore.dev>
In-Reply-To: <538845@nixpkgs.nixlore.dev>
References: <538845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538845/commits/e754e466904c5594ec4cf8660daa7c25b79dd6aa
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 .../ga/gamespy-sdk/gamespy-config.cmake.in    |  6 ++
 pkgs/by-name/ga/gamespy-sdk/package.nix       | 62 +++++++++++++++++++
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ga/gamespy-sdk/gamespy-config.cmake.in
 create mode 100644 pkgs/by-name/ga/gamespy-sdk/package.nix

diff --git a/pkgs/by-name/ga/gamespy-sdk/gamespy-config.cmake.in b/pkgs/by-name/ga/gamespy-sdk/gamespy-config.cmake.in
new file mode 100644
index 000000000000..77ddbd0d886c
--- /dev/null
+++ b/pkgs/by-name/ga/gamespy-sdk/gamespy-config.cmake.in
@@ -0,0 +1,6 @@
+add_library(gamespy::gamespy STATIC IMPORTED)
+set_target_properties(gamespy::gamespy PROPERTIES
+  IMPORTED_LOCATION "@out@/lib/libgamespy.a"
+  INTERFACE_INCLUDE_DIRECTORIES "@out@/include;@out@/include/gamespy"
+  INTERFACE_LINK_LIBRARIES "Threads::Threads"
+)
diff --git a/pkgs/by-name/ga/gamespy-sdk/package.nix b/pkgs/by-name/ga/gamespy-sdk/package.nix
new file mode 100644
index 000000000000..ae3dbdc48c15
--- /dev/null
+++ b/pkgs/by-name/ga/gamespy-sdk/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+}:
+
+stdenv.mkDerivation {
+  pname = "gamespy-sdk";
+  version = "2.06-unstable-2024-12-22";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "TheAssemblyArmada";
+    repo = "GamespySDK";
+    rev = "07e3d15c500415abc281efb74322ab6d9c857eb8";
+    hash = "sha256-0mPYVOIVmnEhooU5JW8i0BahPUV8plttd8ccMmXq0gc=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "GS_OPENSSL" false)
+    (lib.cmakeBool "GS_BUILD_TESTS" false)
+    (lib.cmakeBool "GS_INCLUDE_VOICE" false)
+  ];
+
+  dontUseCmakeInstall = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib $out/include
+    find . -name libgamespy.a -exec cp {} $out/lib/ \;
+    cp -r $PWD/../include/* $out/include/
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    mkdir -p $out/lib/cmake/gamespy
+    cp ${./gamespy-config.cmake.in} $out/lib/cmake/gamespy/gamespy-config.cmake
+    substituteInPlace $out/lib/cmake/gamespy/gamespy-config.cmake \
+      --replace-fail '@out@' "$out"
+  '';
+
+  meta = {
+    description = "GameSpy SDK for online multiplayer server discovery and matchmaking";
+    longDescription = ''
+      Reverse-engineered reimplementation of the GameSpy SDK, providing
+      client-server communication for multiplayer game lobbies, server
+      querying, and NAT negotiation. Used by the Command & Conquer
+      community to enable online play via community-hosted server
+      replacements.
+    '';
+    homepage = "https://github.com/TheAssemblyArmada/GamespySDK";
+    changelog = "https://github.com/TheAssemblyArmada/GamespySDK/commits/main";
+    license = lib.licenses.bsd3;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+}
