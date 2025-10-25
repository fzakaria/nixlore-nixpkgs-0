From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql13Packages.lantern: fix build with cmake4
Date: Sat, 25 Oct 2025 20:36:22 +0000
Message-ID: <455635.patch.ee94892bd8d6@nixpkgs.nixlore.dev>
In-Reply-To: <455635@nixpkgs.nixlore.dev>
References: <455635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455635/commits/ee94892bd8d6c32cbce6d366cef1bfdd4b573999
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/ext/lantern.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/servers/sql/postgresql/ext/lantern.nix b/pkgs/servers/sql/postgresql/ext/lantern.nix
index 449be22a31ec..f4cb17b0d4c7 100644
--- a/pkgs/servers/sql/postgresql/ext/lantern.nix
+++ b/pkgs/servers/sql/postgresql/ext/lantern.nix
@@ -21,6 +21,9 @@ postgresqlBuildExtension (finalAttrs: {
   };
 
   postPatch = ''
+    substituteInPlace lantern_hnsw/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.3)" "cmake_minimum_required(VERSION 3.10)"
+
     patchShebangs --build lantern_hnsw/scripts/link_llvm_objects.sh
   '';
 
