From: "fliiiix" <hi@l33t.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grpc: fix i686 build
Date: Mon, 26 Oct 2026 18:28:26 +0000
Message-ID: <579334.patch.ee94590ced0d@nixpkgs.nixlore.dev>
In-Reply-To: <579334@nixpkgs.nixlore.dev>
References: <579334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579334/commits/ee94590ced0d81fe03a7576d974a0bc3f2d60ecd
X-GitHub-Login: fliiiix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index 8bfa60212f28..b6768dcf1854 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -101,6 +101,12 @@ stdenv.mkDerivation (finalAttrs: {
   # basel BUILD file on case-insensitive filesystems.
   preConfigure = ''
     rm -vf BUILD
+  ''
+  # grpc forces -msse2 on 32-bit x86, which changes the abseil swiss-table
+  # ABI and no longer matches our abseil-cpp/protobuf builds.
+  + lib.optionalString stdenv.hostPlatform.isi686 ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '-msse2' ""
   '';
 
   # When natively compiling, grpc_cpp_plugin is executed from the build directory,
