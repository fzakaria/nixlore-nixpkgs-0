From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobuf: add `proto` output to fix `protobufc` build
Date: Fri, 11 Sep 2026 09:41:41 +0000
Message-ID: <562223.patch.31e7b77199bb@nixpkgs.nixlore.dev>
In-Reply-To: <562223@nixpkgs.nixlore.dev>
References: <562223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562223/commits/31e7b77199bbdd2d5a8fbfad9d8cef585422acfb
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/protobuf/generic.nix            | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/pkgs/development/libraries/protobuf/generic.nix b/pkgs/development/libraries/protobuf/generic.nix
index 958ef2b7d19d..d299f43ba9ce 100644
--- a/pkgs/development/libraries/protobuf/generic.nix
+++ b/pkgs/development/libraries/protobuf/generic.nix
@@ -41,8 +41,24 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "lib"
     "dev"
+    "proto"
   ];
 
+  outputChecks = {
+    out.disallowedReferences = [
+      "dev"
+    ];
+    lib.disallowedReferences = [
+      "out"
+      "dev"
+    ];
+    proto.disallowedReferences = [
+      "out"
+      "lib"
+      "dev"
+    ];
+  };
+
   patches =
     lib.optionals (lib.versionOlder version "22") [
       # fix protobuf-targets.cmake installation paths, and allow for CMAKE_INSTALL_LIBDIR to be absolute
@@ -179,6 +195,23 @@ stdenv.mkDerivation (finalAttrs: {
     GTEST_DEATH_TEST_STYLE = "threadsafe";
   };
 
+  # protoc expects to find `.proto` files relative to itself, so we put those to a separate output and add symlinks.
+  postFixup = ''
+    pushd "$dev" > /dev/null
+
+    find include -name '*.proto' -print0 | while IFS= read -r -d ''' FILE; do
+      mkdir -p "$proto/$(dirname "$FILE")"
+      mkdir -p "$out/$(dirname "$FILE")"
+
+      mv "$FILE" "$proto/$FILE"
+
+      ln -s "$proto/$FILE" "$out/$FILE"
+      ln -s "$proto/$FILE" "$dev/$FILE"
+    done
+
+    popd > /dev/null
+  '';
+
   passthru = {
     tests = {
       pythonProtobuf = python3.pkgs.protobuf;
