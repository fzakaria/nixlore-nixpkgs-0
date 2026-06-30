From: "Anton Tetov Johansson" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite_modern_cpp: init at 3.2-unstable-2023-12-03
Date: Tue, 30 Jun 2026 12:28:24 +0000
Message-ID: <537032.patch.0b5b80956ab8@nixpkgs.nixlore.dev>
In-Reply-To: <537032@nixpkgs.nixlore.dev>
References: <537032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537032/commits/0b5b80956ab8e5db7be6890558849af9701b2ab2
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding header only library sqlite_modern_cpp with the ultimate goal to
replace the vendored headers in pkgs/by-name/li/libdjinterop.

CMake builds tests and could be skipped.

Tested with libdjinterop in https://github.com/NixOS/nixpkgs/pull/536693
---
 pkgs/by-name/sq/sqlite-modern-cpp/package.nix | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/sq/sqlite-modern-cpp/package.nix

diff --git a/pkgs/by-name/sq/sqlite-modern-cpp/package.nix b/pkgs/by-name/sq/sqlite-modern-cpp/package.nix
new file mode 100644
index 000000000000..e95395cf7338
--- /dev/null
+++ b/pkgs/by-name/sq/sqlite-modern-cpp/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  catch2,
+  cmake,
+  sqlite,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sqlite-modern-cpp";
+  version = "3.2-unstable-2023-12-03";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "SqliteModernCpp";
+    repo = "sqlite_modern_cpp";
+    rev = "6e3009973025e0016d5573529067714201338c80";
+    hash = "sha256-DD1EV3rBWe813TEHpa8nCnwHQjUizB5NOx5uGep5tJc=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  buildInputs = [
+    catch2
+    sqlite
+  ];
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5")
+    (lib.cmakeBool "HUNTER_ENABLED" false)
+  ];
+
+  doCheck = true;
+
+  dontUseCmakeInstall = true;
+
+  preConfigure = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'find_package(sqlite3 CONFIG REQUIRED)' \
+                     'find_package(SQLite3 REQUIRED)' \
+      --replace-fail 'sqlite3::sqlite3' 'SQLite::SQLite3'
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include
+    cp -r $src/hdr/. $out/include/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Lightweight C++ wrapper around sqlite3 C api";
+    homepage = "https://github.com/SqliteModernCpp/sqlite_modern_cpp";
+    # no changelog for unstable version, change to
+    # https://github.com/SqliteModernCpp/sqlite_modern_cpp/releases/tag/v${finalAttrs.version}
+    # if there are new releases in the future
+    changelog = "https://github.com/SqliteModernCpp/sqlite_modern_cpp/releases";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tetov ];
+  };
+})
