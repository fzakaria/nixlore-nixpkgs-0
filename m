From: "Anders Kaseorg" <andersk@mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] protobuf-matchers: init at 0.1.1
Date: Tue, 27 Jan 2026 01:17:13 +0000
Message-ID: <484249.patch.30f287c28aa5@nixpkgs.nixlore.dev>
In-Reply-To: <484249@nixpkgs.nixlore.dev>
References: <484249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484249/commits/30f287c28aa53f2ac7e17496959f656677cbab84
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anders Kaseorg <andersk@mit.edu>
---
 pkgs/by-name/pr/protobuf-matchers/package.nix | 46 +++++++++++++++++++
 1 file changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pr/protobuf-matchers/package.nix

diff --git a/pkgs/by-name/pr/protobuf-matchers/package.nix b/pkgs/by-name/pr/protobuf-matchers/package.nix
new file mode 100644
index 000000000000..c245607cee26
--- /dev/null
+++ b/pkgs/by-name/pr/protobuf-matchers/package.nix
@@ -0,0 +1,46 @@
+{
+  cmake,
+  fetchFromGitHub,
+  gtest,
+  lib,
+  protobuf,
+  stdenv,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "protobuf-matchers";
+  version = "0.1.1";
+
+  src = fetchFromGitHub {
+    owner = "inazarenko";
+    repo = "protobuf-matchers";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aIEqmA4JwnGHY80Ehr9tgyxzhAk1nAdiVtPbsI0P0Aw=";
+  };
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+      'target_include_directories(protobuf-matchers PUBLIC ''${CMAKE_CURRENT_SOURCE_DIR})' \
+      'target_include_directories(protobuf-matchers PUBLIC $<BUILD_INTERFACE:''${CMAKE_CURRENT_SOURCE_DIR}> $<INSTALL_INTERFACE:include>)'
+    echo 'target_sources(protobuf-matchers PUBLIC FILE_SET HEADERS
+        FILES protobuf-matchers/protocol-buffer-matchers.h)' >> CMakeLists.txt
+    echo 'install(TARGETS protobuf-matchers
+        FILE_SET HEADERS DESTINATION include)' >> CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [
+    cmake
+  ];
+  buildInputs = [
+    gtest
+    protobuf
+  ];
+
+  meta = {
+    description = "Protocol buffer matchers for gMock/gTest";
+    homepage = "https://github.com/inazarenko/protobuf-matchers";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ andersk ];
+  };
+})
