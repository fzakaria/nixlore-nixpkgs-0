From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] onnxruntime: mark as broken when withFullProtobuf is enabled
Date: Fri, 10 Oct 2025 07:27:56 +0000
Message-ID: <450587.patch.2f15f55753f0@nixpkgs.nixlore.dev>
In-Reply-To: <450587@nixpkgs.nixlore.dev>
References: <450587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450587/commits/2f15f55753f058c659043de771c21176ae4d6fa4
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/onnx/onnx/issues/6094
---
 pkgs/by-name/on/onnxruntime/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 35d2570bf307..12b7424b52cc 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -15,7 +15,6 @@
   howard-hinnant-date,
   libpng,
   nlohmann_json,
-  perl,
   pkg-config,
   python3Packages,
   removeReferencesTo,
@@ -378,5 +377,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       puffnfresh
       ck3d
     ];
+    #  [libprotobuf ERROR /build/source/src/google/protobuf/descriptor_database.cc:642] File already
+    # exists in database: onnx/onnx-ml.proto
+    # https://github.com/onnx/onnx/issues/6094
+    broken = withFullProtobuf;
   };
 })
