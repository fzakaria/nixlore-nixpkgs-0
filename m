From: "Andreas Wendleder" <andreas.wendleder@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pybind11-protobuf: fix build with protobuf 34
Date: Fri, 20 Mar 2026 13:35:47 +0000
Message-ID: <501639.patch.f7dc27539580@nixpkgs.nixlore.dev>
In-Reply-To: <501639@nixpkgs.nixlore.dev>
References: <501639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501639/commits/f7dc27539580c25105b32efd5bf2827006d3401f
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch pybind11-protobuf to use absl::string_view in proto_cast_util.cc,
matching the updated Protobuf/DescriptorDatabase API.
---
 pkgs/by-name/or/or-tools/pybind11-protobuf.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/or/or-tools/pybind11-protobuf.nix b/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
index 32947bbc038f..6e4df8b78a37 100644
--- a/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
+++ b/pkgs/by-name/or/or-tools/pybind11-protobuf.nix
@@ -29,8 +29,15 @@ buildPythonPackage {
   ];
 
   postPatch = ''
+    # Original fix for version pinning
     substituteInPlace cmake/dependencies/CMakeLists.txt \
       --replace-fail 'find_package(protobuf 5.29.2 REQUIRED)' 'find_package(protobuf REQUIRED)'
+
+    # Fix for Protobuf 34.0 (absl::string_view migration)
+    substituteInPlace pybind11_protobuf/proto_cast_util.cc \
+      --replace-fail "const std::string& filename" "absl::string_view filename" \
+      --replace-fail "const std::string& symbol_name" "absl::string_view symbol_name" \
+      --replace-fail "const std::string& containing_type" "absl::string_view containing_type"
   '';
 
   nativeBuildInputs = [ cmake ];
