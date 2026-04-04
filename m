From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsign: fix build
Date: Sat, 04 Apr 2026 00:34:02 +0000
Message-ID: <506447.patch.f3a543eb9aff@nixpkgs.nixlore.dev>
In-Reply-To: <506447@nixpkgs.nixlore.dev>
References: <506447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506447/commits/f3a543eb9affc94af08e20a709766c5e6c76d5d2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsign/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zs/zsign/package.nix b/pkgs/by-name/zs/zsign/package.nix
index 9c54ff4ea46c..40f58d68e1c6 100644
--- a/pkgs/by-name/zs/zsign/package.nix
+++ b/pkgs/by-name/zs/zsign/package.nix
@@ -23,6 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-e4k3W+FkdydqPy3DuhH6MbC+IilLZfqOb7FAbIiv/kM=";
   };
 
+  postPatch = ''
+    substituteInPlace ../../src/common/archive.cpp \
+      --replace-fail "#include <zip.h>" "#include <minizip/zip.h>" \
+      --replace-fail "#include <unzip.h>" "#include <minizip/unzip.h>"
+  '';
+
   sourceRoot = "${finalAttrs.src.name}/build/${platformName}";
 
   nativeBuildInputs = [ pkg-config ];
