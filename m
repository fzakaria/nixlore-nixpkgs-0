From: "ThePhoenix" <ThePhoenix@output.zone>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caffe: fix build with protobuf 36
Date: Tue, 10 Nov 2026 03:10:49 +0000
Message-ID: <585885.patch.8d84e6cdbb5e@nixpkgs.nixlore.dev>
In-Reply-To: <585885@nixpkgs.nixlore.dev>
References: <585885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585885/commits/8d84e6cdbb5e9acb4cfb0b312548618cfa9e0a6d
X-GitHub-Login: ThePhoenix44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link abseil logging libraries, now required via protobuf headers.

ZHF: #584347
---
 pkgs/by-name/ca/caffe/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ca/caffe/package.nix b/pkgs/by-name/ca/caffe/package.nix
index 2ed1e7d4f47b..b02d443f0372 100644
--- a/pkgs/by-name/ca/caffe/package.nix
+++ b/pkgs/by-name/ca/caffe/package.nix
@@ -137,6 +137,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace cmake/Dependencies.cmake --replace-fail \
       'find_package(Boost 1.55 REQUIRED COMPONENTS system thread filesystem)' \
       'find_package(Boost 1.55 REQUIRED COMPONENTS thread filesystem)'
+    substituteInPlace cmake/ProtoBuf.cmake --replace-fail \
+      'list(APPEND Caffe_LINKER_LIBS PUBLIC ''${PROTOBUF_LIBRARIES})' \
+      'list(APPEND Caffe_LINKER_LIBS PUBLIC ''${PROTOBUF_LIBRARIES})
+    find_package(absl CONFIG REQUIRED)
+    list(APPEND Caffe_LINKER_LIBS PUBLIC absl::log absl::check)'
   '';
 
   preConfigure = lib.optionalString pythonSupport ''
