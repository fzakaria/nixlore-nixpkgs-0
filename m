From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] prometheus-cpp-lite: init at 1.0-unstable-2023-08-13
Date: Fri, 21 Nov 2025 12:16:38 +0000
Message-ID: <463732.patch.384a9709e783@nixpkgs.nixlore.dev>
In-Reply-To: <463732@nixpkgs.nixlore.dev>
References: <463732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463732/commits/384a9709e783bed744ef9cb8943270acc5ae1021
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../missing_includes.patch                    | 11 ++++
 .../pr/prometheus-cpp-lite/package.nix        | 58 +++++++++++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/pr/prometheus-cpp-lite/missing_includes.patch
 create mode 100644 pkgs/by-name/pr/prometheus-cpp-lite/package.nix

diff --git a/pkgs/by-name/pr/prometheus-cpp-lite/missing_includes.patch b/pkgs/by-name/pr/prometheus-cpp-lite/missing_includes.patch
new file mode 100644
index 000000000000..92b2d7428c16
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-cpp-lite/missing_includes.patch
@@ -0,0 +1,11 @@
+diff --git a/core/include/prometheus/family.h b/core/include/prometheus/family.h
+index 1c625c1..a3d0e85 100644
+--- a/core/include/prometheus/family.h
++++ b/core/include/prometheus/family.h
+@@ -1,5 +1,6 @@
+ #pragma once
+ 
++#include <stdexcept>
+ #include <cstddef>
+ #include <map>
+ #include <memory>
diff --git a/pkgs/by-name/pr/prometheus-cpp-lite/package.nix b/pkgs/by-name/pr/prometheus-cpp-lite/package.nix
new file mode 100644
index 000000000000..9a9cda17c9bb
--- /dev/null
+++ b/pkgs/by-name/pr/prometheus-cpp-lite/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "prometheus-cpp-lite";
+  version = "1.0-unstable-2023-08-13";
+
+  src = fetchFromGitHub {
+    owner = "biaks";
+    repo = "prometheus-cpp-lite";
+    rev = "48d09c45ee6deb90e02579b03037740e1c01fd27";
+    hash = "sha256-XplbP4wHxK9z8Q5fOnaiL7vzXBaZTJyo/tmXUJN/mb4=";
+  };
+
+  patches = [
+    ./missing_includes.patch
+  ];
+
+  postPatch = ''
+    for dir in . core simpleapi; do
+    substituteInPlace $dir/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.2)' \
+      'cmake_minimum_required(VERSION 3.10)'
+    done
+
+    substituteInPlace 3rdpatry/http-client-lite/CMakeLists.txt --replace-fail \
+      'cmake_minimum_required(VERSION 3.3 FATAL_ERROR)' \
+      'cmake_minimum_required(VERSION 3.10)' \
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/include/prometheus $out/lib
+
+    cp ../core/include/prometheus/* $out/include/prometheus
+    cp ../simpleapi/include/prometheus/* $out/include/prometheus
+    cp simpleapi/libprometheus-cpp-simpleapi.* $out/lib/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "C++ Header-only Prometheus client library";
+    homepage = "https://github.com/biaks/prometheus-cpp-lite";
+    maintainers = [ lib.maintainers.markuskowa ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+  };
+})
