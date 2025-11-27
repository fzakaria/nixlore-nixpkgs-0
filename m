From: "Mathieu Rene" <mathieu.rene@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf_29: fix darwin tests that would fail due to the temporary directory being deleted by a forked child process created by death tests.
Date: Thu, 27 Nov 2025 22:55:47 +0000
Message-ID: <465766.patch.c6c6a3fc6ef2@nixpkgs.nixlore.dev>
In-Reply-To: <465766@nixpkgs.nixlore.dev>
References: <465766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465766/commits/c6c6a3fc6ef2b6b22bcb874c04ff0a968dbdd273
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Backports a commit from a future protobuf version which uses a different
temporary directory for each test process.

- Sets the death test mode to "threadsafe", causing gtest to fork and
exec instead of just forking, making it create a new temporary directory
for this specific test.

(cherry picked from commit a1318763c21a8d55115adec427ca74e6b5346fbb)
---
 .../libraries/protobuf/generic.nix            | 29 ++++++++++++++-----
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 0165766f3fa4..11fa9ebff6c1 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -42,14 +42,23 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'tmpnam(b)' '"'$TMPDIR'/foo"'
   '';
 
-  patches = lib.optionals (lib.versionOlder version "22") [
-    # fix protobuf-targets.cmake installation paths, and allow for CMAKE_INSTALL_LIBDIR to be absolute
-    # https://github.com/protocolbuffers/protobuf/pull/10090
-    (fetchpatch {
-      url = "https://github.com/protocolbuffers/protobuf/commit/a7324f88e92bc16b57f3683403b6c993bf68070b.patch";
-      hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
-    })
-  ];
+  patches =
+    lib.optionals (lib.versionOlder version "22") [
+      # fix protobuf-targets.cmake installation paths, and allow for CMAKE_INSTALL_LIBDIR to be absolute
+      # https://github.com/protocolbuffers/protobuf/pull/10090
+      (fetchpatch {
+        url = "https://github.com/protocolbuffers/protobuf/commit/a7324f88e92bc16b57f3683403b6c993bf68070b.patch";
+        hash = "sha256-SmwaUjOjjZulg/wgNmR/F5b8rhYA2wkKAjHIOxjcQdQ=";
+      })
+    ]
+    ++ lib.optionals (lib.versions.major version == "29") [
+      # fix temporary directory handling to avoid test failures on darwin
+      # https://github.com/NixOS/nixpkgs/issues/464439
+      (fetchpatch {
+        url = "https://github.com/protocolbuffers/protobuf/commit/0e9d0f6e77280b7a597ebe8361156d6bb1971dca.patch";
+        hash = "sha256-rIP+Ft/SWVwh9Oy8y8GSUBgP6CtLCLvGmr6nOqmyHhY=";
+      })
+    ];
 
   # hook to provide the path to protoc executable, used at build time
   build_protobuf =
@@ -100,6 +109,10 @@ stdenv.mkDerivation (finalAttrs: {
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
+  env = lib.optionalAttrs (lib.versions.major version == "29") {
+    GTEST_DEATH_TEST_STYLE = "threadsafe";
+  };
+
   passthru = {
     tests = {
       pythonProtobuf = python3.pkgs.protobuf;
